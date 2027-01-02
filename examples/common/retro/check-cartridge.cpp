// SPDX-License-Identifier: MIT
// Optional second implementation check. See the hardware examples README.
#include <libretro.h>
#include <cstdint>
#include <cstring>
#include <fstream>
#include <iostream>
#include <iterator>
#include <set>
#include <string>
#include <vector>

namespace {
bool snes;
unsigned frame;
bool video_ok;

bool environment(unsigned cmd, void* data) {
    switch (cmd) {
    case RETRO_ENVIRONMENT_GET_SYSTEM_DIRECTORY:
    case RETRO_ENVIRONMENT_GET_SAVE_DIRECTORY:
        *static_cast<const char**>(data) = ".";
        return true;
    case RETRO_ENVIRONMENT_SET_PIXEL_FORMAT:
        return *static_cast<retro_pixel_format*>(data) == RETRO_PIXEL_FORMAT_XRGB8888;
    case RETRO_ENVIRONMENT_SET_INPUT_DESCRIPTORS:
    case RETRO_ENVIRONMENT_SET_VARIABLES:
        return true;
    default:
        return false;
    }
}

int16_t joypad(unsigned port, unsigned device, unsigned index, unsigned id) {
    if (port || index || device != RETRO_DEVICE_JOYPAD) return 0;
    if (!snes)
        return (id == RETRO_DEVICE_ID_JOYPAD_RIGHT && frame <= 16) ||
            id == RETRO_DEVICE_ID_JOYPAD_B;
    if (frame >= 10 && frame < 15)
        return id == RETRO_DEVICE_ID_JOYPAD_RIGHT || id == RETRO_DEVICE_ID_JOYPAD_B;
    if (frame >= 20 && frame < 25) return id == RETRO_DEVICE_ID_JOYPAD_LEFT;
    if (frame >= 28 && frame < 31) return id == RETRO_DEVICE_ID_JOYPAD_START;
    return 0;
}

void video(const void* data, unsigned width, unsigned height, size_t pitch) {
    if (frame != 33 || !data || pitch < width * 4) return;
    if (snes && ((width != 256 && width != 512) || height != 224)) return;
    if (!snes && (width != 160 || height < 192)) return;

    std::set<uint32_t> palette;
    uint32_t hash = 2166136261u;
    // bsnes doubles each horizontal pixel. Compare 5 bits per colour channel
    // to the MiSTer reference after Start has returned to the initial scene.
    unsigned increment = snes ? width / 256 : 1;
    for (unsigned y = 0; y < height; ++y) {
        auto row = static_cast<const uint8_t*>(data) + y * pitch;
        for (unsigned x = 0; x < width; x += increment) {
            uint32_t rgb;
            std::memcpy(&rgb, row + x * 4, sizeof(rgb));
            rgb &= 0xffffff;
            palette.insert(rgb);
            for (int shift : {19, 11, 3})
                hash = (hash ^ ((rgb >> shift) & 31)) * 16777619u;
        }
    }
    std::cout << width << " x " << height << ", " << palette.size() << " colours";
    if (snes) std::cout << ", RGB555 FNV " << std::hex << hash << std::dec;
    std::cout << '\n';
    video_ok = snes ? hash == 0x94977dbcu : palette.size() >= 20;
}
} // namespace

int main(int argc, char** argv) {
    if (argc != 3 || (std::string(argv[1]) != "snes" && std::string(argv[1]) != "atari2600")) {
        std::cerr << "Usage: check-cartridge snes|atari2600 FILE\n";
        return 2;
    }
    snes = std::string(argv[1]) == "snes";
    std::ifstream file(argv[2], std::ios::binary);
    std::vector<uint8_t> bytes(std::istreambuf_iterator<char>{file}, {});
    if (bytes.size() != (snes ? 65536 : 4096)) return 2;
    retro_set_environment(environment);
    retro_set_video_refresh(video);
    retro_set_audio_sample([](int16_t, int16_t) {});
    retro_set_audio_sample_batch([](const int16_t*, size_t n) { return n; });
    retro_set_input_poll([]() {});
    retro_set_input_state(joypad);
    retro_init();

    retro_system_info core{};
    retro_get_system_info(&core);
    std::cout << core.library_name << ' ' << core.library_version << '\n';
    retro_game_info game{argv[2], bytes.data(), bytes.size(), nullptr};
    if (!retro_load_game(&game)) {
        retro_deinit();
        return 1;
    }

    retro_set_controller_port_device(0, RETRO_DEVICE_JOYPAD);
    bool ok = true;
    for (frame = 0; frame < 34; ++frame) {
        retro_run();
        const auto ram = static_cast<const uint8_t*>(retro_get_memory_data(RETRO_MEMORY_SYSTEM_RAM));
        if (!ram || retro_get_memory_size(RETRO_MEMORY_SYSTEM_RAM) < 3) {
            ok = false;
            break;
        }
        if (snes) {
            if (frame == 8) ok &= ram[0] == 60 && ram[1] == 104 && ram[2] == 0;
            if (frame == 17) ok &= ram[0] == 120 && ram[2] == 1;
            if (frame == 27) ok &= ram[0] == 90 && ram[2] == 1;
            if (frame == 33) ok &= ram[0] == 60 && ram[2] == 0;
        } else {
            if (frame == 8) ok &= ram[1] == 94 && ram[2] == 96;
            if (frame == 33) ok &= ram[1] == 110 && ram[0] == 1;
        }
    }
    retro_unload_game();
    retro_deinit();
    std::cout << "Input and score " << (ok ? "passed" : "failed")
              << ", display " << (video_ok ? "passed" : "failed") << '\n';
    return ok && video_ok ? 0 : 1;
}

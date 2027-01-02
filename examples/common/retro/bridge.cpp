// SPDX-License-Identifier: MIT
#include "adapter.cpp"

extern "C" {
void retro_input(Processor* p, unsigned word) {
    if (p && p->board) p->board->input(word);
}
int retro_load(Processor* p, const uint8_t* bytes, unsigned length) {
    return p && p->board && !p->board->cycles && bytes && length &&
           p->board->load(bytes, length);
}
const uint8_t* retro_panel(Processor* p) {
    return p && p->board ? p->board->panel.data() : nullptr;
}
unsigned retro_size(Processor* p) {
    return p && p->board ? p->board->panel.size() : 0;
}
}

#ifndef __EMSCRIPTEN__
#include <fstream>
#include <iostream>
#include <iterator>
#include <string>

static unsigned number(const char* s) {
    size_t n = 0;
    unsigned long x = std::stoul(s, &n, 0);
    if (s[n] || x > 0xfffffffful || s[0] == '-') throw std::invalid_argument(s);
    return unsigned(x);
}

int main(int argc, char** argv) try {
    unsigned count = test_cycles, input = 0;
    std::string output, media;
    for (int i = 1; i < argc; i++) {
        std::string name = argv[i];
        if (++i >= argc) throw std::invalid_argument(name);
        if (name == "--cycles") count = number(argv[i]);
        else if (name == "--input") input = number(argv[i]);
        else if (name == "--panel") output = argv[i];
        else if (name == "--rom") media = argv[i];
        else throw std::invalid_argument(name);
    }
    Processor p;
    if (!processor_reset(&p, 0)) return 1;
    if (!media.empty()) {
        std::ifstream file(media, std::ios::binary);
        if (!file || file.seekg(0, std::ios::end).tellg() > 8388608)
            throw std::invalid_argument("cannot open media or image exceeds 8 MiB");
        file.seekg(0);
        std::vector<uint8_t> content{std::istreambuf_iterator<char>(file), {}};
        if (!retro_load(&p, content.data(), content.size())) throw std::invalid_argument("unsupported ROM");
    }
    if (input) retro_input(&p, input);
    processor_run(&p, count, 0);
    if (!output.empty()) {
        std::ofstream file(output, std::ios::binary);
        file.write(reinterpret_cast<const char*>(retro_panel(&p)), retro_size(&p));
        if (!file) throw std::runtime_error("cannot write panel");
    }
    uint32_t crc = 2166136261u;
    for (auto byte : p.board->panel) crc = (crc ^ byte) * 16777619u;
    std::cout << "{\"panel_fnv\":" << crc;
    for (const auto& pin : Samples::pins)
        std::cout << ",\"" << pin.name << "\":" << (*p.board).*pin.field;
    std::cout << "}\n";
    return p.board->status > 1 ? 1 : 0;
} catch (const std::exception& e) {
    std::cerr << "machine: " << e.what() << '\n';
    return 2;
}
#endif

#pragma once
#include <string>
#include <msclr/marshal_cppstd.h>
inline std::string ToUtf8(System::String^ value) {
    if (System::String::IsNullOrEmpty(value)) return {};
    auto bytes = System::Text::Encoding::UTF8->GetBytes(value);
    std::string result;
    for each (System::Byte b in bytes) result.push_back(static_cast<char>(b));
    return result;
}

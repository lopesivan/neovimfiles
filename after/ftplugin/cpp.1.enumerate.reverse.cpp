// g++ -std=c++23 programa.cpp -o programa
// Itera do último para o primeiro de forma segura
for (auto [index, fruta] :
     frutas | std::views::enumerate | std::views::reverse) {
  std::cout << "Posição " << index << ": " << fruta << std::endl;
}

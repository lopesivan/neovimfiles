// g++ -std=c++23 programa.cpp -o programa
#include <iostream>
#include <ranges> // Necessário para std::views::enumerate
#include <string>
#include <vector>

int main() {
  // Criamos um vetor de strings
  std::vector<std::string> frutas = {"Maçã", "Banana", "Caju", "Damasco"};

  std::cout << "Lista de frutas com seus índices:" << std::endl;

  // O std::views::enumerate retorna um par (índice, valor) para cada elemento
  // O 'auto' deduz o índice como o tipo correto (size_t)
  for (auto [index, fruta] : frutas | std::views::enumerate) {
    std::cout << "Índice: " << index << " | Fruta: " << fruta << std::endl;
  }

  return 0;
}

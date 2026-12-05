
package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
	"strings"
)

const ukuran = 4

var papan [ukuran][ukuran]string

// Menampilkan papan permainan
func tampilkanPapan() {
	fmt.Println("\n===== TIC TAC TOE 4x4 =====")

	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == "" {
				fmt.Print(" . ")
			} else {
				fmt.Printf(" %s ", papan[i][j])
			}
		}
		fmt.Println()
	}
	fmt.Println()
}

// Mengecek apakah pemain menang
func cekMenang(simbol string) bool {

	// Mengecek horizontal
	for i := 0; i < ukuran; i++ {
		menang := true

		for j := 0; j < ukuran; j++ {
			if papan[i][j] != simbol {
				menang = false
				break
			}
		}

		if menang {
			return true
		}
	}

	// Mengecek vertikal
	for j := 0; j < ukuran; j++ {
		menang := true

		for i := 0; i < ukuran; i++ {
			if papan[i][j] != simbol {
				menang = false
				break
			}
		}

		if menang {
			return true
		}
	}

	// Mengecek diagonal kiri atas ke kanan bawah
	menang := true

	for i := 0; i < ukuran; i++ {
		if papan[i][i] != simbol {
			menang = false
			break
		}
	}

	if menang {
		return true
	}

	// Mengecek diagonal kanan atas ke kiri bawah
	menang = true

	for i := 0; i < ukuran; i++ {
		if papan[i][ukuran-1-i] != simbol {
			menang = false
			break
		}
	}

	return menang
}

// Mengecek apakah papan sudah penuh
func papanPenuh() bool {
	for i := 0; i < ukuran; i++ {
		for j := 0; j < ukuran; j++ {
			if papan[i][j] == "" {
				return false
			}
		}
	}

	return true
}

// Program utama
func main() {
	reader := bufio.NewReader(os.Stdin)

	pemain := "X"

	fmt.Println("SELAMAT DATANG DI GAME TIC TAC TOE")
	fmt.Println("Ukuran papan: 4 x 4")
	fmt.Println("Pemain harus menyusun 4 simbol untuk menang.")

	for {
		tampilkanPapan()

		fmt.Println("Giliran pemain:", pemain)

		var baris, kolom int

		fmt.Print("Masukkan baris (1-4): ")

		inputBaris, _ := reader.ReadString('\n')
		inputBaris = strings.TrimSpace(inputBaris)

		var err error
		baris, err = strconv.Atoi(inputBaris)

		if err != nil || baris < 1 || baris > 4 {
			fmt.Println("Input baris tidak valid!")
			continue
		}

		fmt.Print("Masukkan kolom (1-4): ")

		inputKolom, _ := reader.ReadString('\n')
		inputKolom = strings.TrimSpace(inputKolom)

		kolom, err = strconv.Atoi(inputKolom)

		if err != nil || kolom < 1 || kolom > 4 {
			fmt.Println("Input kolom tidak valid!")
			continue
		}

		// Mengubah posisi menjadi indeks array
		baris--
		kolom--

		// Mengecek apakah kotak sudah terisi
		if papan[baris][kolom] != "" {
			fmt.Println("Kotak sudah terisi! Pilih posisi lain.")
			continue
		}

		// Memasukkan simbol pemain
		papan[baris][kolom] = pemain

		// Mengecek kemenangan
		if cekMenang(pemain) {
			tampilkanPapan()
			fmt.Println("SELAMAT! PEMAIN", pemain, "MENANG!")
			break
		}

		// Mengecek hasil seri
		if papanPenuh() {
			tampilkanPapan()
			fmt.Println("PERMAINAN SERI!")
			break
		}

		// Mengganti giliran pemain
		if pemain == "X" {
			pemain = "O"
		} else {
			pemain = "X"
		}
	}
}


```mermaid
erDiagram

    KATEGORI ||--o{ BUKU : memiliki
    KATEGORI {
        int id_kategori PK
        string nama_kategori
    }

    RAK_BUKU ||--o{ BUKU : menyimpan
    RAK_BUKU {
        int id_rak PK
        string nama_rak
        string lokasi_rak
    }

    PETUGAS ||--o{ BUKU : mengelola
    PETUGAS {
        int id_petugas PK
        string nama_petugas
       
    }

    PEMINJAM ||--o{ BUKU : meminjam
    PEMINJAM {
        int id_peminjam PK
        string nama_peminjam
        string alamat
        string no_hp
    }

    BUKU {
        int id_buku PK
        int id_kategori FK
        int id_rak FK
        int id_petugas FK
        int id_peminjam FK
        string judul
        string pengarang
        string penerbit
        int tahun_terbit
        int stok
        date tanggal_pinjam
        date tanggal_kembali
        string status
    }


```


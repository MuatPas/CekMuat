# Database: MuatPas (Cloud Firestore)

## 1. Peta koleksi

```
users/{uid}
trucks/{truckId}
trips/{tripId}
deliveryNotes/{noteId}
loads/{loadId}                      (fase 2)
loads/{loadId}/interests/{driverId} (fase 2)
```

```mermaid
erDiagram
    USERS ||--o{ TRUCKS : memiliki
    USERS ||--o{ TRIPS : membuat
    TRUCKS ||--o{ TRIPS : dipakai
    TRIPS ||--o| DELIVERY_NOTES : menghasilkan
    USERS ||--o{ LOADS : memasang
    LOADS ||--o{ INTERESTS : diminati
```

Semua berat disimpan dalam **kg** dan ukuran dalam **cm**. Semua waktu memakai `timestamp`.

## 2. Koleksi

### `users/{uid}`

| Field | Tipe | Wajib | Keterangan |
|-------|------|-------|------------|
| name | string | ya | Nama |
| email | string | ya | Dari Firebase Auth |
| phone | string | tidak | Nomor HP |
| role | string | ya | `owner`, `driver`, `shipper` |
| createdAt | timestamp | ya | |

`role` hanya mengatur tampilan, bukan hak akses.

### `trucks/{truckId}`

| Field | Tipe | Wajib | Keterangan |
|-------|------|-------|------------|
| ownerId | string | ya | uid pemilik |
| plateNumber | string | ya | Plat nomor |
| type | string | tidak | mis. "Engkel bak" |
| jbiKg | number | ya | Dari dokumen uji |
| emptyWeightKg | number | ya | Berat kosong |
| bedLengthCm, bedWidthCm, bedHeightCm | number | tidak | Ukuran bak (P1) |
| floorHeightCm | number | tidak | Tinggi lantai bak dari tanah (P1) |
| roadClass | string | tidak | `I`, `II`, `III` (P1) |
| inspectionValidUntil | timestamp | tidak | Masa berlaku uji berkala |
| createdAt, updatedAt | timestamp | ya | |

### `trips/{tripId}`

| Field | Tipe | Wajib | Keterangan |
|-------|------|-------|------------|
| ownerId | string | ya | |
| truckId | string | ya | |
| truckSnapshot | map | ya | `plateNumber`, `jbiKg`, `emptyWeightKg` saat perjalanan dibuat |
| origin, destination | string | ya | |
| crewWeightKg | number | ya | Berat sopir, kernet, penumpang |
| items | array<map> | ya | `name`, `qty`, `unitWeightKg`; maksimal 100 |
| totalCargoKg | number | ya | Hasil hitung |
| maxPayloadKg | number | ya | Hasil hitung |
| usagePercent | number | ya | Hasil hitung |
| checkResult | string | ya | `safe`, `nearLimit`, `over` |
| weightSource | string | ya | `estimate`, `weighed` |
| groupId | string | tidak | Menghubungkan rit hasil pembagian |
| tripNumber | number | tidak | Rit ke berapa |
| status | string | ya | `draft`, `ready`, `onRoute`, `done`, `cancelled` |
| createdAt, updatedAt | timestamp | ya | |

`truckSnapshot` disalin agar riwayat tidak berubah ketika data truk diubah atau dihapus.

### `deliveryNotes/{noteId}`

`noteId` memakai ID sama dengan `tripId`, sehingga satu perjalanan hanya punya satu surat jalan. Isi QR: `muatpas:note:{noteId}`.

| Field | Tipe | Wajib | Keterangan |
|-------|------|-------|------------|
| ownerId | string | ya | |
| plateNumber | string | ya | |
| origin, destination | string | ya | |
| items | array<map> | ya | Salinan dari trip |
| totalCargoKg, maxPayloadKg | number | ya | |
| checkResult | string | ya | `safe` atau `nearLimit` |
| weightSource | string | ya | |
| issuedAt | timestamp | ya | |

Dokumen ini tidak bisa diubah setelah dibuat. Jangan isi data pribadi. Bila perjalanan batal, aplikasi perlu menandainya. Di MVP, tampilan pemindai menulis bahwa surat jalan adalah catatan saat diterbitkan.

### `loads/{loadId}` (fase 2)

| Field | Tipe | Wajib | Keterangan |
|-------|------|-------|------------|
| shipperId | string | ya | |
| originCity, destinationCity | string | ya | |
| goods | string | ya | Jenis barang |
| weightKg | number | ya | |
| pickupDate | timestamp | ya | |
| offeredPrice | number | tidak | Rupiah |
| status | string | ya | `open`, `taken`, `done`, `cancelled` |
| createdAt | timestamp | ya | |

### `loads/{loadId}/interests/{driverId}` (fase 2)

| Field | Tipe | Keterangan |
|-------|------|------------|
| driverName | string | |
| phone | string | Dibagikan sopir atas persetujuannya |
| truckType | string | |
| createdAt | timestamp | |

## 3. Contoh dokumen `trips`

```json
{
  "ownerId": "uid_123",
  "truckId": "truck_abc",
  "truckSnapshot": { "plateNumber": "B 1234 XYZ", "jbiKg": 8250, "emptyWeightKg": 3000 },
  "origin": "Bekasi",
  "destination": "Bandung",
  "crewWeightKg": 130,
  "items": [{ "name": "Karung beras", "qty": 80, "unitWeightKg": 50 }],
  "totalCargoKg": 4000,
  "maxPayloadKg": 5120,
  "usagePercent": 78.1,
  "checkResult": "safe",
  "weightSource": "estimate",
  "status": "draft",
  "createdAt": "<timestamp server>",
  "updatedAt": "<timestamp server>"
}
```

## 4. Aturan keamanan

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    function signedIn() {
      return request.auth != null;
    }
    function isMine(data) {
      return signedIn() && data.ownerId == request.auth.uid;
    }

    match /users/{uid} {
      allow read, write: if signedIn() && request.auth.uid == uid;
    }

    match /trucks/{truckId} {
      allow read, delete: if isMine(resource.data);
      allow create: if isMine(request.resource.data);
      allow update: if isMine(resource.data) && isMine(request.resource.data);
    }

    match /trips/{tripId} {
      allow read, delete: if isMine(resource.data);
      allow create: if isMine(request.resource.data);
      allow update: if isMine(resource.data) && isMine(request.resource.data);
    }

    match /deliveryNotes/{noteId} {
      allow get: if signedIn();
      allow list: if isMine(resource.data);
      allow create: if isMine(request.resource.data)
        && request.resource.data.checkResult in ['safe', 'nearLimit'];
      allow update, delete: if false;
    }

    // Fase 2
    match /loads/{loadId} {
      allow read: if signedIn();
      allow create: if signedIn()
        && request.resource.data.shipperId == request.auth.uid;
      allow update: if signedIn()
        && resource.data.shipperId == request.auth.uid
        && request.resource.data.shipperId == resource.data.shipperId;
      allow delete: if signedIn()
        && resource.data.shipperId == request.auth.uid;

      match /interests/{driverId} {
        allow create, update, delete: if signedIn() && request.auth.uid == driverId;
        allow read: if signedIn() && (
          request.auth.uid == driverId ||
          get(/databases/$(database)/documents/loads/$(loadId)).data.shipperId == request.auth.uid
        );
      }
    }
  }
}
```

**Catatan penting**
- Aturan ini **belum diuji**. Uji di Firebase Emulator atau Rules Playground sebelum dipakai.
- Query daftar harus menyertakan `where('ownerId', isEqualTo: uid)`, kalau tidak akan ditolak.
- Perhitungan dilakukan di HP, jadi pengguna yang memodifikasi aplikasi bisa mengirim angka palsu. Untuk produk sungguhan, hitung ulang di server.
- Aturan ini belum memvalidasi tipe dan rentang nilai, juga belum mengunci perubahan muatan setelah status `ready`. Tambahkan sebelum rilis publik.

## 5. Indeks

| Koleksi | Field | Untuk |
|---------|-------|-------|
| trips | ownerId ASC, createdAt DESC | Riwayat |
| loads | status ASC, originCity ASC, destinationCity ASC, pickupDate ASC | Cari muatan balik |

## 6. Struktur folder Flutter yang disarankan

```
lib/
  main.dart
  core/            tema, router, konstanta (ambang 90%, berat orang 130 kg)
  features/
    auth/
    trucks/        model, repository, layar
    trips/         model, repository, layar
    load_check/    load_calculator.dart, trip_splitter.dart
    delivery_note/ QR, pemindai
    history/
test/
  load_calculator_test.dart
  trip_splitter_test.dart
```

Buat `load_calculator.dart` dan `trip_splitter.dart` sebagai Dart murni tanpa Firebase supaya mudah diuji.

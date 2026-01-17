<!doctype html>
<html lang="id">

<head>
    <meta charset="utf-8">
    <title>Laporan Pesanan</title>
    <style>
        body {
            font-family: DejaVu Sans, sans-serif;
            font-size: 12px;
        }

        .header {
            text-align: center;
            margin-bottom: 10px;
        }

        .title {
            font-size: 16px;
            font-weight: 700;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }

        table,
        th,
        td {
            border: 1px solid #444;
        }

        th,
        td {
            padding: 6px 8px;
            text-align: left;
        }

        th {
            background: #f2f2f2;
        }

        .center {
            text-align: center;
        }

        .small {
            font-size: 11px;
            color: #555;
        }
    </style>
</head>

<body>

    <div class="header">
        <div class="title"><?php echo isset($settings->site_name) ? $settings->site_name : 'FixinAja'; ?></div>
        <div class="small">Laporan Pesanan - <?php echo date('d M Y'); ?></div>
    </div>

    <table>
        <thead>
            <tr>
                <th class="center">No</th>
                <th class="center">Tanggal</th>
                <th class="center">Nama Layanan</th>
                <th class="center">Nama Pelanggan</th>
                <th class="center">Kontak</th>
                <th class="center">Alamat</th>
                <th class="center">Status</th>
                <th class="center">Harga</th>
            </tr>
        </thead>
        <tbody>
            <?php
            $no = 1;
            $total = 0;
            foreach ($pesanan as $p):
                // pastikan ada field harga dari join
                $harga = isset($p->harga) ? (float)$p->harga : 0;
                // jika status selesai, tambahkan ke total penghasilan
                if (isset($p->status_pesanan) && strtolower($p->status_pesanan) === 'selesai') {
                    $total += $harga;
                }
            ?>
                <tr>
                    <td class="center"><?php echo $no++; ?></td>
                    <td class="center"><?php echo isset($p->created_at) ? date('d-m-Y', strtotime($p->created_at)) : '-'; ?></td>
                    <td class="center"><?php echo htmlspecialchars($p->nama_layanan ?? '-'); ?></td>
                    <td class="center"><?php echo htmlspecialchars($p->nama_pelanggan ?? '-'); ?></td>
                    <td class="center"><?php echo htmlspecialchars($p->kontak_pelanggan ?? '-'); ?></td>
                     <td class="center"><?php echo htmlspecialchars($p->alamat_rumah ?? '-'); ?></td>
                    <td class="center"><?php echo htmlspecialchars($p->status_pesanan ?? '-'); ?></td>
                    <td class="center"><?php echo number_format($harga, 0, ',', '.'); ?></td>
                </tr>
            <?php endforeach; ?>
        </tbody>
        <tfoot>
            <tr>
                <td colspan="2" class="center"><strong>Total (Pesanan Selesai)</strong></td>
                <td colspan="6" class="center"><strong><?php echo number_format($total, 0, ',', '.'); ?></strong></td>
            </tr>
        </tfoot>
    </table>

</body>

</html>
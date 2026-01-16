<?php
defined('BASEPATH') OR exit('No direct script access allowed');

use Dompdf\Dompdf;

class Report extends CI_Controller {

    public function __construct()
    {
        parent::__construct();
        // Models digunakan untuk mengambil data pesanan
        $this->load->model('Pesanan_model');
        $this->load->model('Settings_model');

        // Pastikan composer autoload tersedia; jika tidak, coba include manual
        if (!class_exists('Dompdf\\Dompdf')) {
            $composer = APPPATH . '../vendor/autoload.php';
            if (file_exists($composer)) {
                require_once $composer;
            }
        }
    }

    /**
     * Generate PDF laporan semua pesanan dan tampilkan/unduh
     */
    public function pesanan_pdf()
    {
        $data['pesanan'] = $this->Pesanan_model->get_all_with_katalog();
        $data['settings'] = $this->Settings_model->get_settings();

        // Render view menjadi string HTML
        $html = $this->load->view('admin/pesanan_pdf', $data, true);

        // Buat instance Dompdf
        $dompdf = new Dompdf();
        $dompdf->loadHtml($html);
        // ukuran kertas A4 portrait
        $dompdf->setPaper('A4', 'portrait');
        $dompdf->render();

        // Nama file
        $filename = 'laporan_pesanan_' . date('Ymd_His') . '.pdf';

        // Stream ke browser. Attachment 0 = inline (buka di browser), 1 = download
        $dompdf->stream($filename, ['Attachment' => 0]);
    }

}

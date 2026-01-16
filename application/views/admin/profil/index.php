<?php $this->load->view('templates/admin_header', ['title' => 'Profil Website']); ?>

<!-- Flash Messages -->
<?php if($this->session->flashdata('success')): ?>
    <div class="alert alert-success"><?= $this->session->flashdata('success') ?></div>
<?php endif; ?>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h2>Profil Website</h2>
</div>

<div class="card">
    <div class="card-body">
        <?= form_open_multipart('admin/profil') ?>

    <div class="row align-items-start">
        <!-- Kolom kiri: Admin -->
        <div class="col-md-6">
            <h5>Profile Admin</h5>
            <div class="mb-3">
                <label class="form-label">Nama Lengkap</label>
                <input type="text" class="form-control" name="nama_lengkap" 
                    value="<?= $admin->nama_lengkap ?? '' ?>">
            </div>

            <div class="mb-3">
                <label class="form-label">Foto Profil Saat Ini</label><br>
                <img src="<?= base_url($admin->poto_profile ?? 'assets/img/default.png') ?>" 
                    alt="Foto Profil" class="img-thumbnail mb-2" style="max-width: 150px;">
            </div>

            <div class="mb-3">
                <label class="form-label">Upload Foto Profil Baru</label>
                <input type="file" class="form-control" name="poto_profile">
                <small class="text-muted">Maksimal 5 MB</small>
            </div>
        </div>

        <!-- Kolom kanan: Kontak -->
        <div class="col-md-6">
            <h5>Profile Website</h5>
            <div class="mb-3">
                <label class="form-label">Nomor Telepon</label>
                <input type="text" class="form-control" name="no_telp" 
                    value="<?= $settings->no_telp ?? '' ?>">
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" class="form-control" name="email" 
                    value="<?= $settings->email ?? '' ?>">
            </div>
            <div class="mb-3">
                <label class="form-label">Alamat</label>
                <textarea class="form-control" name="alamat" rows="3"><?= $settings->alamat ?? '' ?></textarea>
            </div>
            <div class="mb-3">
                <label class="form-label">Instagram</label>
                <input type="url" class="form-control" name="instagram" 
                    value="<?= $settings->instagram ?? '' ?>" placeholder="https://instagram.com/username">
            </div>
            <div class="mb-3">
                <label class="form-label">Whatsapp</label>
                <input type="url" class="form-control" name="whatsapp" 
                    value="<?= $settings->whatsapp ?? '' ?>" placeholder="https://wa.me/no_handphone">
            </div>
        </div>
    </div>

    <!-- Tombol Simpan -->
    <div class="d-flex justify-content-end mt-4">
        <button type="submit" class="btn btn-primary">
            <i class="fas fa-save me-1"></i> Simpan Perubahan
        </button>
    </div>

    <?= form_close() ?>

    </div>
</div>

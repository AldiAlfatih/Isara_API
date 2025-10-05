# 1. Gunakan Python versi 3.11 sebagai dasar
FROM python:3.11-slim

# 2. Tetapkan direktori kerja di dalam container
WORKDIR /app

# 3. Salin file requirements.txt terlebih dahulu untuk efisiensi caching
COPY requirements.txt .

# 4. Instal semua library Python yang dibutuhkan
#    --no-cache-dir untuk menjaga ukuran image tetap kecil
RUN pip install --no-cache-dir -r requirements.txt

# 5. Salin semua sisa file proyek (app.py, model, labels) ke dalam container
COPY . .

# 6. Jalankan server Flask saat container dimulai
#    Hugging Face akan menyediakan variabel PORT secara otomatis, kita pakai port 7860
CMD ["python", "app.py"]
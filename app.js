const fs = require("fs");
const { BlobServiceClient } = require("@azure/storage-blob");
const path = require("path");

const main = async () => {
  try {
    const [, , paramFile] = process.argv;
    if (!paramFile) {
      console.error("Usage: vhpazure.exe <paramFile>");
      process.exit(1);
    }
    const params = JSON.parse(fs.readFileSync(paramFile, "utf-8"));
    const { conn, container, file } = params;

    const blobServiceClient = BlobServiceClient.fromConnectionString(conn);
    const containerClient = blobServiceClient.getContainerClient(container);

    await containerClient.createIfNotExists();

    const blobName = path.basename(file);
    const blockBlobClient = containerClient.getBlockBlobClient(blobName);

    await blockBlobClient.uploadFile(file);

    console.log("Upload success");
    process.exit(0);
  } catch (err) {
    console.error("Upload failed:", err.message);
    process.exit(1);
  }
};

main();

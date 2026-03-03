const fs = require("fs");
const path = require("path");
const { ShareServiceClient } = require("@azure/storage-file-share");

const main = async () => {
  try {
    const [, , paramFile] = process.argv;
    if (!paramFile) {
      console.error("Usage: vhpazure.exe <paramFile>");
      process.exit(1);
    }
    const params = JSON.parse(fs.readFileSync(paramFile, "utf-8"));
    const { conn, share, file } = params;

    const service = ShareServiceClient.fromConnectionString(conn);
    const shareClient = service.getShareClient(share.toLowerCase());
    await shareClient.createIfNotExists();

    const dirClient = shareClient.getDirectoryClient("");
    const fileName = path.basename(file);
    const fileClient = dirClient.getFileClient(fileName);

    const fileSize = fs.statSync(file).size;
    await fileClient.create(fileSize);
    await fileClient.uploadFile(file);

    console.log(`Upload file ${fileName} success`);
    process.exit(0);
  } catch (err) {
    console.error("Upload failed:", err.message);
    process.exit(1);
  }
};

main();

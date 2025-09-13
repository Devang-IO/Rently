#Base image
FROM node:18

#set working directory
WORKDIR /app

#install os packages for prisma (using apt instead of apk)
RUN apt-get update && apt-get install -y openssl && rm -rf /var/lib/apt/lists/*

#copy package files and install dependencies
COPY package*.json ./
RUN npm install 

# Copy prisma schema first
COPY prisma ./prisma/

#Generate prisma client
RUN npx prisma generate

# Copy the rest of the app code
COPY . .

# Use a dummy DATABASE_URL for build time
ENV DATABASE_URL="mongodb://dummy:27017/dummy"

#build the next js app
RUN npm run build

#Expose the port
EXPOSE 3000

#start the app
CMD ["npm" , "start"]
FROM node:16.5.0

WORKDIR /app
RUN git clone http://192.168.1.219/sunqianhu/intel.git
RUN npm install
EXPOSE 5173:5173
CMD ["npm","run","dev"]

class GridItem {
  final String imageUrl;
  final String name;

  const GridItem({required this.imageUrl, required this.name});
}

const List<GridItem> gridItems = [
  GridItem(imageUrl: '', name: 'Janakpur'),
  GridItem(imageUrl: '', name: 'Typescript'),
  GridItem(imageUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/amazonwebservices/amazonwebservices-plain-wordmark.svg', name: 'AWS'),
  GridItem(imageUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/azure/azure-original.svg', name: 'Azure'),
  GridItem(imageUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/nodejs/nodejs-original.svg', name: 'Nodejs'),
  GridItem(imageUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/postgresql/postgresql-original.svg', name: 'PosgresSQL'),
  GridItem(imageUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/python/python-original.svg', name: 'Python'),
  GridItem(imageUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mongodb/mongodb-original.svg', name: 'MongoDB'),
  GridItem(imageUrl: 'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/java/java-original.svg', name: 'Java'),
];

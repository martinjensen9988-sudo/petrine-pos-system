export type Product = {
  id: string;
  name: string;
  price: number;
  active: boolean;
};

export type Order = {
  id: string;
  status: 'created' | 'paid' | 'shipped' | 'cancelled';
  total?: number;
};

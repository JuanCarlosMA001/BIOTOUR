import Footer from "./components/comunes/Footer";
import Header from "./components/comunes/Header";
import Rutas from "./router";

export default function App() {
  return (
    <div className="d-flex flex-column min-vh-100">
      <Header />
      <Rutas />
      <Footer />
    </div>
  );
}

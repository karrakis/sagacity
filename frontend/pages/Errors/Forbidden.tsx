import { Link } from "@inertiajs/react";
import Layout from "../../components/Layout";

export default function Forbidden() {
  return (
    <Layout>
      <div className="text-center py-20">
        <p className="text-6xl font-bold text-stone-200">403</p>
        <h1 className="text-xl font-semibold text-stone-700 mt-4">
          Access denied
        </h1>
        <p className="text-stone-400 mt-2 text-sm">
          You don't have permission to do that.
        </p>
        <Link
          href="/"
          className="mt-6 inline-block text-indigo-600 text-sm hover:underline"
        >
          ← Back to feed
        </Link>
      </div>
    </Layout>
  );
}

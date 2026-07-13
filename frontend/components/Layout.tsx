import { usePage, Link } from "@inertiajs/react";
import type { SharedProps } from "../types";

export default function Layout({ children }: { children: React.ReactNode }) {
  const { auth, flash } = usePage<SharedProps>().props;

  return (
    <div className="min-h-screen bg-stone-50 text-stone-900">
      <nav className="sticky top-0 z-10 bg-white border-b border-stone-200 px-4 py-3 flex items-center justify-between">
        <Link
          href="/"
          className="text-xl font-bold tracking-tight text-indigo-700"
        >
          Sagacity
        </Link>
        <div className="flex items-center gap-4 text-sm">
          {auth.user ? (
            <>
              <Link
                href="/stories"
                className="text-stone-600 hover:text-stone-900"
              >
                My Stories
              </Link>
              <Link
                href="/users/sign_out"
                method="delete"
                as="button"
                className="text-stone-500 hover:text-stone-900"
              >
                Sign out
              </Link>
            </>
          ) : (
            <Link
              href="/users/sign_in"
              className="text-indigo-600 font-medium hover:underline"
            >
              Sign in
            </Link>
          )}
        </div>
      </nav>

      {(flash?.notice || flash?.alert) && (
        <div className="max-w-3xl mx-auto px-4 pt-4">
          {flash.notice && (
            <div className="rounded-md bg-green-50 border border-green-200 text-green-800 px-4 py-3 text-sm">
              {flash.notice}
            </div>
          )}
          {flash.alert && (
            <div className="rounded-md bg-red-50 border border-red-200 text-red-800 px-4 py-3 text-sm">
              {flash.alert}
            </div>
          )}
        </div>
      )}

      <main className="max-w-3xl mx-auto px-4 py-8">{children}</main>
    </div>
  );
}

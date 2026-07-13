import { useForm } from "@inertiajs/react";
import type { StoryListItem } from "../../types";

type FormFields = {
  title: string;
  synopsis: string;
  status: string;
};

type Props = {
  story?: Pick<StoryListItem, "id" | "title" | "synopsis" | "status">;
  action: string;
  method?: "post" | "patch";
};

export default function StoryForm({ story, action, method = "post" }: Props) {
  const { data, setData, submit, processing, errors } = useForm<FormFields>({
    title: story?.title ?? "",
    synopsis: story?.synopsis ?? "",
    status: story?.status ?? "draft",
  });

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    submit(method, action);
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-5">
      <div>
        <label className="block text-sm font-medium text-stone-700 mb-1">
          Title
        </label>
        <input
          type="text"
          value={data.title}
          onChange={(e) => setData("title", e.target.value)}
          className="w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"
          placeholder="Give your story a title"
          maxLength={255}
        />
        {errors.title && (
          <p className="mt-1 text-xs text-red-600">{errors.title}</p>
        )}
      </div>

      <div>
        <label className="block text-sm font-medium text-stone-700 mb-1">
          Synopsis
        </label>
        <textarea
          value={data.synopsis}
          onChange={(e) => setData("synopsis", e.target.value)}
          rows={4}
          className="w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 resize-none"
          placeholder="A brief description of your story (optional)"
        />
      </div>

      <div>
        <label className="block text-sm font-medium text-stone-700 mb-2">
          Status
        </label>
        <div className="flex gap-4">
          {(["draft", "final"] as const).map((s) => (
            <label key={s} className="flex items-center gap-2 cursor-pointer">
              <input
                type="radio"
                name="status"
                value={s}
                checked={data.status === s}
                onChange={() => setData("status", s)}
                className="text-indigo-600"
              />
              <span className="text-sm capitalize">{s}</span>
            </label>
          ))}
        </div>
        {data.status === "final" && (
          <p className="mt-1.5 text-xs text-amber-600">
            ⚠ Once published as final, this cannot be changed back to draft.
          </p>
        )}
        {errors.status && (
          <p className="mt-1 text-xs text-red-600">{errors.status}</p>
        )}
      </div>

      <div className="flex gap-3 pt-2">
        <button
          type="submit"
          disabled={processing}
          className="bg-indigo-600 text-white px-5 py-2 rounded-lg text-sm font-medium hover:bg-indigo-700 disabled:opacity-50 transition-colors"
        >
          {processing ? "Saving…" : story ? "Save changes" : "Create story"}
        </button>
        <a
          href={story ? `/stories/${story.id}` : "/stories"}
          className="px-5 py-2 rounded-lg text-sm text-stone-600 hover:text-stone-900 border border-stone-200 hover:bg-stone-50 transition-colors"
        >
          Cancel
        </a>
      </div>
    </form>
  );
}

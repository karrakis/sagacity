import { useForm } from "@inertiajs/react";
import type { Chapter, StoryListItem } from "../../../types";

type FormFields = {
  title: string;
  content: string;
  status: string;
};

type Props = {
  story: Pick<StoryListItem, "id" | "title">;
  chapter?: Chapter;
  action: string;
  method?: "post" | "patch";
};

export default function ChapterForm({
  story,
  chapter,
  action,
  method = "post",
}: Props) {
  const { data, setData, submit, processing, errors } = useForm<FormFields>({
    title: chapter?.title ?? "",
    content: chapter?.content ?? "",
    status: chapter?.status ?? "draft",
  });

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    submit(method, action);
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-5">
      <div>
        <label className="block text-sm font-medium text-stone-700 mb-1">
          Chapter title
        </label>
        <input
          type="text"
          value={data.title}
          onChange={(e) => setData("title", e.target.value)}
          className="w-full rounded-lg border border-stone-300 px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"
          placeholder="Chapter title"
          maxLength={255}
        />
        {errors.title && (
          <p className="mt-1 text-xs text-red-600">{errors.title}</p>
        )}
      </div>

      <div>
        <label className="block text-sm font-medium text-stone-700 mb-1">
          Content
        </label>
        <p className="text-xs text-stone-400 mb-2">
          Separate paragraphs with a blank line. Readers can leave comments on
          each paragraph.
        </p>
        <textarea
          value={data.content}
          onChange={(e) => setData("content", e.target.value)}
          rows={20}
          className="w-full rounded-lg border border-stone-300 px-3 py-2 text-sm font-mono focus:outline-none focus:ring-2 focus:ring-indigo-500 resize-y"
          placeholder="Write your chapter here…"
        />
        {errors.content && (
          <p className="mt-1 text-xs text-red-600">{errors.content}</p>
        )}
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
      </div>

      <div className="flex gap-3 pt-2">
        <button
          type="submit"
          disabled={processing}
          className="bg-indigo-600 text-white px-5 py-2 rounded-lg text-sm font-medium hover:bg-indigo-700 disabled:opacity-50 transition-colors"
        >
          {processing ? "Saving…" : chapter ? "Save changes" : "Create chapter"}
        </button>
        <a
          href={
            chapter
              ? `/stories/${story.id}/chapters/${chapter.id}`
              : `/stories/${story.id}`
          }
          className="px-5 py-2 rounded-lg text-sm text-stone-600 hover:text-stone-900 border border-stone-200 hover:bg-stone-50 transition-colors"
        >
          Cancel
        </a>
      </div>
    </form>
  );
}

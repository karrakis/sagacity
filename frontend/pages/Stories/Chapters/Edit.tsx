import Layout from "../../../components/Layout";
import ChapterForm from "../../../components/ChapterForm";
import type { Chapter, StoryListItem } from "../../../types";

type Props = {
  story: Pick<StoryListItem, "id" | "title">;
  chapter: Chapter;
};

export default function ChaptersEdit({ story, chapter }: Props) {
  return (
    <Layout>
      <div>
        <nav className="text-sm text-stone-400 mb-6 flex items-center gap-1.5">
          <a href={`/stories/${story.id}`} className="hover:text-stone-600">
            {story.title}
          </a>
          <span>›</span>
          <a
            href={`/stories/${story.id}/chapters/${chapter.id}`}
            className="hover:text-stone-600"
          >
            {chapter.title}
          </a>
          <span>›</span>
          <span className="text-stone-600">Edit</span>
        </nav>
        <h1 className="text-2xl font-bold mb-6">Edit Chapter</h1>
        <ChapterForm
          story={story}
          chapter={chapter}
          action={`/stories/${story.id}/chapters/${chapter.id}`}
          method="patch"
        />
      </div>
    </Layout>
  );
}

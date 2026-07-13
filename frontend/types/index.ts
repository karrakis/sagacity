export type FlashData = {
  notice?: string;
  alert?: string;
};

export type AuthUser = {
  id: number;
  name: string;
  email: string;
};

export type SharedProps = {
  auth: { user: AuthUser | null };
  flash?: FlashData;
};

export type StoryStatus = "draft" | "final";

export type Author = {
  id: number;
  name: string;
};

export type StoryListItem = {
  id: number;
  title: string;
  synopsis: string | null;
  status: StoryStatus;
  displayable_rating: number | null;
  chapter_count: number;
  author: Author;
  created_at: string;
};

export type Chapter = {
  id: number;
  title: string;
  position: number;
  status: StoryStatus;
  content?: string;
};

export type InlineComment = {
  id: number;
  anchor: string;
  body: string;
  user: Author;
  created_at: string;
};

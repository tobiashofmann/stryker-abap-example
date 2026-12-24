import { defineAbapConfig } from '@abap/stryker-config';

export default defineAbapConfig({
  reporters: ['abap-html', 'abap-json', 'abap-clear-text', 'progress'],
  abap: { sourceDirs: ['src'] },
});

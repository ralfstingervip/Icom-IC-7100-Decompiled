; ============================================================================
; Function: sub_FFF25A4F
; Address:  0xFFF25A4F - 0xFFF25AA8 (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF266A3 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF68587 (sub_FFF68587) [Code_Near_Call]
; ============================================================================

sub_FFF25A4F:
  ; XREF IN: 0xFFF266A3(Code_Near_Call)
  FFF25A4F  7EA6              push.l  r6
  FFF25A51  EF16              mov.l   r1, r6
  FFF25A53  05342B04          bsr.a   sub_FFF68587  ; XREF OUT: 0xFFF68587:sub_FFF68587
  FFF25A57  EF14              mov.l   r1, r4
  FFF25A59  6121              cmp     #2, r1
  FFF25A5B  2B04              ble.b   loc_FFF25A5F  ; XREF OUT: 0xFFF25A5F:loc_FFF25A5F
  FFF25A5D  6604              mov.l   #0, r4
loc_FFF25A5F:
  ; XREF IN: 0xFFF25A5B(Code_Near_Jump)
  FFF25A5F  5B66              movu.b  r6, r6
  FFF25A61  6106              cmp     #0, r6
  FFF25A63  2123              bne.b   loc_FFF25A86  ; XREF OUT: 0xFFF25A86:loc_FFF25A86
  FFF25A65  FB32D5B6F9FF      mov.l   #unk_FFF9B6D5, r3  ; XREF OUT: 0xFFF9B6D5:unk_FFF9B6D5
  FFF25A6B  FEC435            movu.b  [r4, r3], r5
  FFF25A6E  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25A74  593456            movu.b  56h[r3], r4
  FFF25A77  6435              and     #3, r5
  FFF25A79  75243F            and     #3Fh, r4 ; '?'
  FFF25A7C  6C65              shll    #6, r5
  FFF25A7E  5754              or      r5, r4
  FFF25A80  C73456            mov.b   r4, 56h[r3]
  FFF25A83  3F6601            rtsd    #4, r6-r6
loc_FFF25A86:
  ; XREF IN: 0xFFF25A63(Code_Near_Jump)
  FFF25A86  FB32D8B6F9FF      mov.l   #unk_FFF9B6D8, r3  ; XREF OUT: 0xFFF9B6D8:unk_FFF9B6D8
  FFF25A8C  FEC435            movu.b  [r4, r3], r5
  FFF25A8F  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25A95  593429            movu.b  29h[r3], r4
  FFF25A98  6435              and     #3, r5
  FFF25A9A  7624F300          and     #0F3h, r4
  FFF25A9E  6C25              shll    #2, r5
  FFF25AA0  5754              or      r5, r4
  FFF25AA2  C73429            mov.b   r4, 29h[r3]
  FFF25AA5  3F6601            rtsd    #4, r6-r6

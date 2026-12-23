; ============================================================================
; Function: sub_FFF4C334
; Address:  0xFFF4C334 - 0xFFF4C36D (size=57 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF346CE (sub_FFF3469E) [Code_Near_Call]
;   <- 0xFFF4C2F6 (sub_FFF4C291) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF4C334:
  ; XREF IN: 0xFFF346CE(Code_Near_Call), 0xFFF4C2F6(Code_Near_Call)
  FFF4C334  6E67              pushm   r6-r7
  FFF4C336  6080              sub     #8, sp
  FFF4C338  EF27              mov.l   r2, r7
  FFF4C33A  EF16              mov.l   r1, r6
  FFF4C33C  FB22B5EEF9FF      mov.l   #unk_FFF9EEB5, r2  ; XREF OUT: 0xFFF9EEB5:unk_FFF9EEB5
  FFF4C342  EF01              mov.l   sp, r1
  FFF4C344  6673              mov.l   #7, r3
  FFF4C346  7F8F              smovf
  FFF4C348  B1E5              movu.b  6[r6], r5
  FFF4C34A  75257F            and     #7Fh, r5
  FFF4C34D  755547            cmp     #47h, r5 ; 'G'
  FFF4C350  211A              bne.b   loc_FFF4C36A  ; XREF OUT: 0xFFF4C36A:loc_FFF4C36A
  FFF4C352  EF02              mov.l   sp, r2
  FFF4C354  6673              mov.l   #7, r3
  FFF4C356  EF71              mov.l   r7, r1
  FFF4C358  05A3F202          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4C35C  6101              cmp     #0, r1
  FFF4C35E  200C              beq.b   loc_FFF4C36A  ; XREF OUT: 0xFFF4C36A:loc_FFF4C36A
  FFF4C360  B1E5              movu.b  6[r6], r5
  FFF4C362  76258000          and     #80h, r5
  FFF4C366  7855              bset    #5, r5
  FFF4C368  81E5              mov.b   r5, 6[r6]
loc_FFF4C36A:
  ; XREF IN: 0xFFF4C350(Code_Near_Jump), 0xFFF4C35E(Code_Near_Jump)
  FFF4C36A  3F6704            rtsd    #10h, r6-r7

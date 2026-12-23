; ============================================================================
; Function: sub_FFF3AA45
; Address:  0xFFF3AA45 - 0xFFF3AA82 (size=61 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3922A (sub_FFF3920F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF39D9D (sub_FFF39D9D) [Code_Near_Jump]
; ============================================================================

sub_FFF3AA45:
  ; XREF IN: 0xFFF3922A(Code_Near_Call)
  FFF3AA45  7EA6              push.l  r6
  FFF3AA47  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AA4D  595F35            movu.b  35h[r5], r15
  FFF3AA50  FB528BB6F9FF      mov.l   #unk_FFF9B68B, r5  ; XREF OUT: 0xFFF9B68B:unk_FFF9B68B
  FFF3AA56  5B11              movu.b  r1, r1
  FFF3AA58  FB6247CAF9FF      mov.l   #unk_FFF9CA47, r6  ; XREF OUT: 0xFFF9CA47:unk_FFF9CA47
  FFF3AA5E  FEC154            movu.b  [r1, r5], r4
  FFF3AA61  716101            add     #1, r6, r1
  FFF3AA64  6603              mov.l   #0, r3
loc_FFF3AA66:
  ; XREF IN: 0xFFF3AA79(Code_Near_Jump)
  FFF3AA66  FDC132            shll    #1, r3, r2
  FFF3AA69  FEC215            movu.b  [r2, r1], r5
  FFF3AA6C  4745              cmp     r4, r5
  FFF3AA6E  1D                bne.s   loc_FFF3AA73  ; XREF OUT: 0xFFF3AA73:loc_FFF3AA73
  FFF3AA6F  FEC26F            movu.b  [r2, r6], r15
  FFF3AA72  09                bra.s   loc_FFF3AA7B  ; XREF OUT: 0xFFF3AA7B:loc_FFF3AA7B
loc_FFF3AA73:
  ; XREF IN: 0xFFF3AA6E(Code_Near_Jump)
  FFF3AA73  6213              add     #1, r3
  FFF3AA75  5B33              movu.b  r3, r3
  FFF3AA77  6133              cmp     #3, r3
  FFF3AA79  23ED              bltu.b  loc_FFF3AA66  ; XREF OUT: 0xFFF3AA66:loc_FFF3AA66
loc_FFF3AA7B:
  ; XREF IN: 0xFFF3AA72(Code_Near_Jump)
  FFF3AA7B  EFF1              mov.l   r15, r1
  FFF3AA7D  7EB6              pop     r6
  FFF3AA7F  381EF3            bra.w   sub_FFF39D9D  ; XREF OUT: 0xFFF39D9D:sub_FFF39D9D

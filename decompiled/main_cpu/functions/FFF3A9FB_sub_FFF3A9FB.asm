; ============================================================================
; Function: sub_FFF3A9FB
; Address:  0xFFF3A9FB - 0xFFF3AA45 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF391FB (sub_FFF391E0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3A10F (sub_FFF3A10F) [Code_Near_Call]
;   -> 0xFFF39D9D (sub_FFF39D9D) [Code_Near_Jump]
; ============================================================================

sub_FFF3A9FB:
  ; XREF IN: 0xFFF391FB(Code_Near_Call)
  FFF3A9FB  FB528BB6F9FF      mov.l   #unk_FFF9B68B, r5  ; XREF OUT: 0xFFF9B68B:unk_FFF9B68B
  FFF3AA01  5B11              movu.b  r1, r1
  FFF3AA03  FBF241CAF9FF      mov.l   #unk_FFF9CA41, r15  ; XREF OUT: 0xFFF9CA41:unk_FFF9CA41
  FFF3AA09  FEC154            movu.b  [r1, r5], r4
  FFF3AA0C  71F101            add     #1, r15, r1
  FFF3AA0F  6603              mov.l   #0, r3
loc_FFF3AA11:
  ; XREF IN: 0xFFF3AA3B(Code_Near_Jump)
  FFF3AA11  FDC132            shll    #1, r3, r2
  FFF3AA14  FEC215            movu.b  [r2, r1], r5
  FFF3AA17  4745              cmp     r4, r5
  FFF3AA19  211C              bne.b   loc_FFF3AA35  ; XREF OUT: 0xFFF3AA35:loc_FFF3AA35
  FFF3AA1B  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AA21  FEC2F5            movu.b  [r2, r15], r5
  FFF3AA24  593431            movu.b  31h[r3], r4
  FFF3AA27  6435              and     #3, r5
  FFF3AA29  7624F900          and     #0F9h, r4
  FFF3AA2D  6C15              shll    #1, r5
  FFF3AA2F  5754              or      r5, r4
  FFF3AA31  C73431            mov.b   r4, 31h[r3]
  FFF3AA34  09                bra.s   loc_FFF3AA3D  ; XREF OUT: 0xFFF3AA3D:loc_FFF3AA3D
loc_FFF3AA35:
  ; XREF IN: 0xFFF3AA19(Code_Near_Jump)
  FFF3AA35  6213              add     #1, r3
  FFF3AA37  5B33              movu.b  r3, r3
  FFF3AA39  6133              cmp     #3, r3
  FFF3AA3B  23D6              bltu.b  loc_FFF3AA11  ; XREF OUT: 0xFFF3AA11:loc_FFF3AA11
loc_FFF3AA3D:
  ; XREF IN: 0xFFF3AA34(Code_Near_Jump)
  FFF3AA3D  39D2F6            bsr.w   sub_FFF3A10F  ; XREF OUT: 0xFFF3A10F:sub_FFF3A10F
  FFF3AA40  6611              mov.l   #1, r1
  FFF3AA42  385BF3            bra.w   sub_FFF39D9D  ; XREF OUT: 0xFFF39D9D:sub_FFF39D9D

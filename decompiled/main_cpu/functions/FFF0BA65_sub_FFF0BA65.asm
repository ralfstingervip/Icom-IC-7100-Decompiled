; ============================================================================
; Function: sub_FFF0BA65
; Address:  0xFFF0BA65 - 0xFFF0BA9F (size=62 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0BDA0 (sub_FFF0BD6A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0AB97 (sub_FFF0AB97) [Code_Near_Call]
;   -> 0xFFF0ABC9 (sub_FFF0ABEF) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0BA65..0xFFF0BA9F ---
sub_FFF0BA65:
  ; XREF IN: 0xFFF0BDA0(Code_Near_Call)
  FFF0BA65  6E67              pushm   r6-r7
  FFF0BA67  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0BA6D  EF17              mov.l   r1, r7
  FFF0BA6F  EF26              mov.l   r2, r6
  FFF0BA71  B049              movu.b  1[r4], r1
  FFF0BA73  7542FF            mov.l   #-1, r2
  FFF0BA76  5B66              movu.b  r6, r6
  FFF0BA78  391FF1            bsr.w   sub_FFF0AB97  ; XREF OUT: 0xFFF0AB97:sub_FFF0AB97
  FFF0BA7B  6106              cmp     #0, r6
  FFF0BA7D  200D              beq.b   loc_FFF0BA8A  ; XREF OUT: 0xFFF0BA8A:loc_FFF0BA8A
  FFF0BA7F  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0BA85  B0C5              movu.b  2[r4], r5
  FFF0BA87  FD2015            mov.b   r5, [r1+]
loc_FFF0BA8A:
  ; XREF IN: 0xFFF0BA7D(Code_Near_Jump)
  FFF0BA8A  5B77              movu.b  r7, r7
  FFF0BA8C  FB52E8D4F7FF      mov.l   #unk_FFF7D4E8, r5  ; XREF OUT: 0xFFF7D4E8:unk_FFF7D4E8
  FFF0BA92  6C47              shll    #4, r7
  FFF0BA94  4B75              add     r7, r5
  FFF0BA96  EC54              mov.l   [r5], r4
  FFF0BA98  7F14              jsr     r4
  FFF0BA9A  6F67              popm    r6-r7
  FFF0BA9C  382DF1            bra.w   loc_FFF0ABC9  ; XREF OUT: 0xFFF0ABC9:loc_FFF0ABC9
; --- Chunk 0xFFF0ABC9..0xFFF0ABCD ---
loc_FFF0ABC9:
  ; XREF IN: 0xFFF0AC0F(Code_Near_Jump), 0xFFF0AC35(Code_Near_Jump), 0xFFF0AC47(Code_Near_Jump), 0xFFF0AC59(Code_Near_Jump), 0xFFF0AC77(Code_Near_Jump), 0xFFF0AC95(Code_Near_Jump), 0xFFF0ACB3(Code_Near_Jump), 0xFFF0ACC5(Code_Near_Jump), ... (+1)
  FFF0ABC9  F814FD            mov.b   #-3, [r1]
  FFF0ABCC  02                rts

; ============================================================================
; Function: sub_FFF4F393
; Address:  0xFFF4F393 - 0xFFF4F3A3 (size=58 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF4651B (sub_FFF46159) [Code_Near_Call]
;   <- 0xFFF46540 (sub_FFF46159) [Code_Near_Call]
;   <- 0xFFF49A10 (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4F393..0xFFF4F3A3 ---
sub_FFF4F393:
  ; XREF IN: 0xFFF4651B(Code_Near_Call), 0xFFF46540(Code_Near_Call), 0xFFF49A10(Code_Near_Call)
  FFF4F393  EF15              mov.l   r1, r5
  FFF4F395  EF23              mov.l   r2, r3
  FFF4F397  FB122A3B0000      mov.l   #byte_3B2A, r1  ; XREF OUT: 0x00003B2A:byte_3B2A
  FFF4F39D  EF52              mov.l   r5, r2
  FFF4F39F  5F33              movu.w  r3, r3
  FFF4F3A1  2EC8              bra.b   loc_FFF4F369  ; XREF OUT: 0xFFF4F369:loc_FFF4F369
; --- Chunk 0xFFF4F369..0xFFF4F393 ---
loc_FFF4F369:
  ; XREF IN: 0xFFF4F3A1(Code_Near_Jump)
  FFF4F369  EF1F              mov.l   r1, r15
  FFF4F36B  5E148001          movu.w  300h[r1], r4
  FFF4F36F  6601              mov.l   #0, r1
  FFF4F371  5F33              movu.w  r3, r3
  FFF4F373  2E17              bra.b   loc_FFF4F38A  ; XREF OUT: 0xFFF4F38A:loc_FFF4F38A
loc_FFF4F375:
  ; XREF IN: 0xFFF4F38C(Code_Near_Jump)
  FFF4F375  5825              movu.b  [r2], r5
  FFF4F377  FE04F5            mov.b   r5, [r4, r15]
  FFF4F37A  6214              add     #1, r4
  FFF4F37C  5F44              movu.w  r4, r4
  FFF4F37E  7604FF02          cmp     #2FFh, r4
  FFF4F382  2504              bleu.b  loc_FFF4F386  ; XREF OUT: 0xFFF4F386:loc_FFF4F386
  FFF4F384  6604              mov.l   #0, r4
loc_FFF4F386:
  ; XREF IN: 0xFFF4F382(Code_Near_Jump)
  FFF4F386  6211              add     #1, r1
  FFF4F388  6212              add     #1, r2
loc_FFF4F38A:
  ; XREF IN: 0xFFF4F373(Code_Near_Jump)
  FFF4F38A  4731              cmp     r3, r1
  FFF4F38C  29E9              blt.b   loc_FFF4F375  ; XREF OUT: 0xFFF4F375:loc_FFF4F375
  FFF4F38E  DBF48001          mov.w   r4, 300h[r15]
  FFF4F392  02                rts

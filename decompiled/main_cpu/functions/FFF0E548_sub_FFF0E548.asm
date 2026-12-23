; ============================================================================
; Function: sub_FFF0E548
; Address:  0xFFF0E548 - 0xFFF0E55D (size=63 bytes, chunks=2)
; Callers (15):
;   <- 0xFFF0A180 (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0A18E (sub_FFF0A0F0) [Code_Near_Call]
;   <- 0xFFF0E5EC (sub_FFF0E5D5) [Code_Near_Call]
;   <- 0xFFF0FB8B (sub_FFF0FB52) [Code_Near_Call]
;   <- 0xFFF25B09 (sub_FFF25AA8) [Code_Near_Call]
;   <- 0xFFF294E7 (sub_FFF29487) [Code_Near_Call]
;   <- 0xFFF294F7 (sub_FFF29487) [Code_Near_Call]
;   <- 0xFFF2958B (sub_FFF29570) [Code_Near_Call]
;   <- 0xFFF295A1 (sub_FFF29570) [Code_Near_Call]
;   <- 0xFFF2C4CB (sub_FFF2C498) [Code_Near_Call]
;   <- 0xFFF2C4E6 (sub_FFF2C498) [Code_Near_Call]
;   <- 0xFFF2C506 (sub_FFF2C498) [Code_Near_Call]
;   <- 0xFFF2C512 (sub_FFF2C498) [Code_Near_Call]
;   <- 0xFFF2D9EE (sub_FFF2D9B5) [Code_Near_Call]
;   <- 0xFFF2D9F8 (sub_FFF2D9B5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E4F2 (sub_FFF0E4F2) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0E548..0xFFF0E55D ---
sub_FFF0E548:
  ; XREF IN: 0xFFF0A180(Code_Near_Call), 0xFFF0A18E(Code_Near_Call), 0xFFF0E5EC(Code_Near_Call), 0xFFF0FB8B(Code_Near_Call), 0xFFF25B09(Code_Near_Call), 0xFFF294E7(Code_Near_Call), 0xFFF294F7(Code_Near_Call), 0xFFF2958B(Code_Near_Call), ... (+7)
  FFF0E548  5B22              movu.b  r2, r2
  FFF0E54A  6102              cmp     #0, r2
  FFF0E54C  19                bne.s   loc_FFF0E555  ; XREF OUT: 0xFFF0E555:loc_FFF0E555
  FFF0E54D  FB22F0060000      mov.l   #byte_6F0, r2  ; XREF OUT: 0x000006F0:byte_6F0
  FFF0E553  2E9F              bra.b   sub_FFF0E4F2  ; XREF OUT: 0xFFF0E4F2:sub_FFF0E4F2
loc_FFF0E555:
  ; XREF IN: 0xFFF0E54C(Code_Near_Jump)
  FFF0E555  FB22C0C10000      mov.l   #byte_C1C0, r2  ; XREF OUT: 0x0000C1C0:byte_C1C0
  FFF0E55B  2EBB              bra.b   loc_FFF0E516  ; XREF OUT: 0xFFF0E516:loc_FFF0E516
; --- Chunk 0xFFF0E516..0xFFF0E540 ---
loc_FFF0E516:
  ; XREF IN: 0xFFF0E55B(Code_Near_Jump)
  FFF0E516  EF15              mov.l   r1, r5
  FFF0E518  75411E            mov.l   #1Eh, r1
  FFF0E51B  660F              mov.l   #0, r15
  FFF0E51D  6613              mov.l   #1, r3
loc_FFF0E51F:
  ; XREF IN: 0xFFF0E537(Code_Near_Jump)
  FFF0E51F  EC24              mov.l   [r2], r4
  FFF0E521  6104              cmp     #0, r4
  FFF0E523  200E              beq.b   loc_FFF0E531  ; XREF OUT: 0xFFF0E531:loc_FFF0E531
  FFF0E525  06852501          cmp     4[r2].l, r5
  FFF0E529  2408              bgtu.b  loc_FFF0E531  ; XREF OUT: 0xFFF0E531:loc_FFF0E531
  FFF0E52B  4745              cmp     r4, r5
  FFF0E52D  FCDB33            scltu.l r3
  FFF0E530  09                bra.s   loc_FFF0E539  ; XREF OUT: 0xFFF0E539:loc_FFF0E539
loc_FFF0E531:
  ; XREF IN: 0xFFF0E523(Code_Near_Jump), 0xFFF0E529(Code_Near_Jump)
  FFF0E531  621F              add     #1, r15
  FFF0E533  6282              add     #8, r2
  FFF0E535  6011              sub     #1, r1
  FFF0E537  21E8              bne.b   loc_FFF0E51F  ; XREF OUT: 0xFFF0E51F:loc_FFF0E51F
loc_FFF0E539:
  ; XREF IN: 0xFFF0E530(Code_Near_Jump)
  FFF0E539  6C73              shll    #7, r3
  FFF0E53B  4BF3              add     r15, r3
  FFF0E53D  5B31              movu.b  r3, r1
  FFF0E53F  02                rts

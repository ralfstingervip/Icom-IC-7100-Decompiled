; ============================================================================
; Function: sub_FFF1C5D5
; Address:  0xFFF1C5D5 - 0xFFF1C626 (size=81 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B97D (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
; ============================================================================

sub_FFF1C5D5:
  ; XREF IN: 0xFFF1B97D(Code_Near_Call)
  FFF1C5D5  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF1C5DB  5845              movu.b  [r4], r5
  FFF1C5DD  FB32E0E90000      mov.l   #byte_E9E0, r3  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF1C5E3  F03B              bclr    #3, [r3].b
  FFF1C5E5  6105              cmp     #0, r5
  FFF1C5E7  203E              beq.b   loc_FFF1C625  ; XREF OUT: 0xFFF1C625:loc_FFF1C625
  FFF1C5E9  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C5EF  5845              movu.b  [r4], r5
  FFF1C5F1  6105              cmp     #0, r5
  FFF1C5F3  2132              bne.b   loc_FFF1C625  ; XREF OUT: 0xFFF1C625:loc_FFF1C625
  FFF1C5F5  0588FBFE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C5F9  6101              cmp     #0, r1
  FFF1C5FB  212A              bne.b   loc_FFF1C625  ; XREF OUT: 0xFFF1C625:loc_FFF1C625
  FFF1C5FD  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C603  5845              movu.b  [r4], r5
  FFF1C605  6115              cmp     #1, r5
  FFF1C607  211E              bne.b   loc_FFF1C625  ; XREF OUT: 0xFFF1C625:loc_FFF1C625
  FFF1C609  FB42B6B50000      mov.l   #byte_B5B6, r4  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1C60F  714502            add     #2, r4, r5
  FFF1C612  F456              btst    #6, [r5].b
  FFF1C614  2011              beq.b   loc_FFF1C625  ; XREF OUT: 0xFFF1C625:loc_FFF1C625
  FFF1C616  F447              btst    #7, [r4].b
  FFF1C618  200D              beq.b   loc_FFF1C625  ; XREF OUT: 0xFFF1C625:loc_FFF1C625
  FFF1C61A  F446              btst    #6, [r4].b
  FFF1C61C  11                beq.s   loc_FFF1C625  ; XREF OUT: 0xFFF1C625:loc_FFF1C625
  FFF1C61D  FB32E0E90000      mov.l   #byte_E9E0, r3  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF1C623  F033              bset    #3, [r3].b
loc_FFF1C625:
  ; XREF IN: 0xFFF1C5E7(Code_Near_Jump), 0xFFF1C5F3(Code_Near_Jump), 0xFFF1C5FB(Code_Near_Jump), 0xFFF1C607(Code_Near_Jump), 0xFFF1C614(Code_Near_Jump), 0xFFF1C618(Code_Near_Jump), 0xFFF1C61C(Code_Near_Jump)
  FFF1C625  02                rts

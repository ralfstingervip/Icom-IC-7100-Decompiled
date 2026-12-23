; ============================================================================
; Function: sub_FFF6BAF9
; Address:  0xFFF6BAF9 - 0xFFF6BB32 (size=57 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF68E49 (sub_FFF68E05) [Code_Near_Call]
;   <- 0xFFF68EFD (sub_FFF68E05) [Code_Near_Call]
;   <- 0xFFF6BB48 (sub_FFF6B22F) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5E085 (sub_FFF5E085) [Code_Near_Call]
; ============================================================================

sub_FFF6BAF9:
  ; XREF IN: 0xFFF68E49(Code_Near_Call), 0xFFF68EFD(Code_Near_Call), 0xFFF6BB48(Code_Near_Jump)
  FFF6BAF9  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6BAFF  5845              movu.b  [r4], r5
  FFF6BB01  6105              cmp     #0, r5
  FFF6BB03  212E              bne.b   loc_FFF6BB31  ; XREF OUT: 0xFFF6BB31:loc_FFF6BB31
  FFF6BB05  05C414FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF6BB09  6101              cmp     #0, r1
  FFF6BB0B  2026              beq.b   loc_FFF6BB31  ; XREF OUT: 0xFFF6BB31:loc_FFF6BB31
  FFF6BB0D  057825FF          bsr.a   sub_FFF5E085  ; XREF OUT: 0xFFF5E085:sub_FFF5E085
  FFF6BB11  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6BB17  F256D402          bset    #6, 2D4h[r5].b
  FFF6BB1B  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6BB21  F8441D            mov.b   #1Dh, [r4]
  FFF6BB24  FB4261DA0000      mov.l   #byte_DA61, r4  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF6BB2A  3C4A00            mov.b   #0, 0Ah[r4]
  FFF6BB2D  F25FD402          bclr    #7, 2D4h[r5].b
loc_FFF6BB31:
  ; XREF IN: 0xFFF6BB03(Code_Near_Jump), 0xFFF6BB0B(Code_Near_Jump)
  FFF6BB31  02                rts

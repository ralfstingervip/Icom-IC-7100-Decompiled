; ============================================================================
; Function: sub_FFF3BE6C
; Address:  0xFFF3BE6C - 0xFFF3BE81 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41C1D (sub_FFF4184B) [Code_Near_Call]
; ============================================================================

sub_FFF3BE6C:
  ; XREF IN: 0xFFF41C1D(Code_Near_Call)
  FFF3BE6C  5F15              movu.w  r1, r5
  FFF3BE6E  6601              mov.l   #0, r1
  FFF3BE70  7555C5            cmp     #-3Bh, r5
  FFF3BE73  210D              bne.b   loc_FFF3BE80  ; XREF OUT: 0xFFF3BE80:loc_FFF3BE80
  FFF3BE75  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3BE7B  F456              btst    #6, [r5].b
  FFF3BE7D  13                beq.s   loc_FFF3BE80  ; XREF OUT: 0xFFF3BE80:loc_FFF3BE80
  FFF3BE7E  6611              mov.l   #1, r1
loc_FFF3BE80:
  ; XREF IN: 0xFFF3BE73(Code_Near_Jump), 0xFFF3BE7D(Code_Near_Jump)
  FFF3BE80  02                rts

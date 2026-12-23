; ============================================================================
; Function: sub_FFF54525
; Address:  0xFFF54525 - 0xFFF54541 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BFA2 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF544D3 (sub_FFF544D3) [Code_Near_Call]
;   -> 0xFFF54D69 (sub_FFF54D69) [Code_Near_Call]
;   -> 0xFFF4881A (sub_FFF4881A) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Jump]
; ============================================================================

sub_FFF54525:
  ; XREF IN: 0xFFF1BFA2(Code_Near_Call)
  FFF54525  39AEFF            bsr.w   sub_FFF544D3  ; XREF OUT: 0xFFF544D3:sub_FFF544D3
  FFF54528  394108            bsr.w   sub_FFF54D69  ; XREF OUT: 0xFFF54D69:sub_FFF54D69
  FFF5452B  05EF42FF          bsr.a   sub_FFF4881A  ; XREF OUT: 0xFFF4881A:sub_FFF4881A
  FFF5452F  390709            bsr.w   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF54532  6101              cmp     #0, r1
  FFF54534  1A                bne.s   loc_FFF5453E  ; XREF OUT: 0xFFF5453E:loc_FFF5453E
  FFF54535  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF5453B  F059              bclr    #1, [r5].b
  FFF5453D  02                rts
loc_FFF5453E:
  ; XREF IN: 0xFFF54534(Code_Near_Jump)
  FFF5453E  38DD07            bra.w   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B

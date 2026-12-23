; ============================================================================
; Function: sub_FFF1D385
; Address:  0xFFF1D385 - 0xFFF1D3C9 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B77C (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF1D385:
  ; XREF IN: 0xFFF1B77C(Code_Near_Call)
  FFF1D385  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1D38A  F23C0802          bclr    #4, 208h[r3].b
  FFF1D38E  F2380453          bclr    #0, 5304h[r3].b
  FFF1D392  5A342403          movu.b  324h[r3], r4
  FFF1D396  7624F800          and     #0F8h, r4
  FFF1D39A  6534              or      #3, r4
  FFF1D39C  CB342403          mov.b   r4, 324h[r3]
  FFF1D3A0  5A352453          movu.b  5324h[r3], r5
  FFF1D3A4  7625F300          and     #0F3h, r5
  FFF1D3A8  CB352453          mov.b   r5, 5324h[r3]
  FFF1D3AC  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF1D3B1  F15460            bset    #4, 60h[r5].b
loc_FFF1D3B4:
  ; XREF IN: 0xFFF1D3B7(Code_Near_Jump)
  FFF1D3B4  F55460            btst    #4, 60h[r5].b
  FFF1D3B7  20FD              beq.b   loc_FFF1D3B4  ; XREF OUT: 0xFFF1D3B4:loc_FFF1D3B4
  FFF1D3B9  03                nop
  FFF1D3BA  03                nop
  FFF1D3BB  03                nop
  FFF1D3BC  03                nop
  FFF1D3BD  F13844            bclr    #0, 44h[r3].b
  FFF1D3C0  F2300453          bset    #0, 5304h[r3].b
  FFF1D3C4  F2340802          bset    #4, 208h[r3].b
  FFF1D3C8  02                rts

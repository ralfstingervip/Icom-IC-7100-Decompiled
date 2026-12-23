; ============================================================================
; Function: sub_FFF68C85
; Address:  0xFFF68C85 - 0xFFF68CB4 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BEA0 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF68C85:
  ; XREF IN: 0xFFF1BEA0(Code_Near_Call)
  FFF68C85  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF68C8B  F15E47            bclr    #6, 47h[r5].b
  FFF68C8E  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68C94  F84400            mov.b   #0, [r4]
  FFF68C97  FB42B81C0100      mov.l   #byte_11CB8, r4  ; XREF OUT: 0x00011CB8:byte_11CB8
  FFF68C9D  F15F47            bclr    #7, 47h[r5].b
  FFF68CA0  F84400            mov.b   #0, [r4]
  FFF68CA3  FB42B71C0100      mov.l   #byte_11CB7, r4  ; XREF OUT: 0x00011CB7:byte_11CB7
  FFF68CA9  F25FD802          bclr    #7, 2D8h[r5].b
  FFF68CAD  F15F78            bclr    #7, 78h[r5].b
  FFF68CB0  F84400            mov.b   #0, [r4]
  FFF68CB3  02                rts

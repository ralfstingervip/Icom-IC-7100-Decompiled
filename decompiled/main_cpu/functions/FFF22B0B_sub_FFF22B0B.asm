; ============================================================================
; Function: sub_FFF22B0B
; Address:  0xFFF22B0B - 0xFFF22B57 (size=76 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF22783 (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF22A58 (sub_FFF22A0E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1ABFD (sub_FFF1ABFD) [Code_Near_Call]
; ============================================================================

sub_FFF22B0B:
  ; XREF IN: 0xFFF22783(Code_Near_Call), 0xFFF22A58(Code_Near_Call)
  FFF22B0B  7EA6              push.l  r6
  FFF22B0D  FB4203D60000      mov.l   #byte_D603, r4  ; XREF OUT: 0x0000D603:byte_D603
  FFF22B13  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22B19  EF16              mov.l   r1, r6
  FFF22B1B  EF41              mov.l   r4, r1
  FFF22B1D  66A3              mov.l   #0Ah, r3
  FFF22B1F  F5550B            btst    #5, 0Bh[r5].b
  FFF22B22  15                beq.s   loc_FFF22B27  ; XREF OUT: 0xFFF22B27:loc_FFF22B27
  FFF22B23  6241              add     #4, r1
  FFF22B25  6663              mov.l   #6, r3
loc_FFF22B27:
  ; XREF IN: 0xFFF22B22(Code_Near_Jump)
  FFF22B27  FB2215AB0000      mov.l   #byte_AB15, r2  ; XREF OUT: 0x0000AB15:byte_AB15
  FFF22B2D  5825              movu.b  [r2], r5
  FFF22B2F  FBF216AB0000      mov.l   #byte_AB16, r15  ; XREF OUT: 0x0000AB16:byte_AB16
  FFF22B35  40F5              sub     [r15], r5
  FFF22B37  6165              cmp     #6, r5
  FFF22B39  200D              beq.b   loc_FFF22B46  ; XREF OUT: 0xFFF22B46:loc_FFF22B46
  FFF22B3B  824E              mov.b   r6, 9[r4]
  FFF22B3D  6602              mov.l   #0, r2
  FFF22B3F  05BE80FF          bsr.a   sub_FFF1ABFD  ; XREF OUT: 0xFFF1ABFD:sub_FFF1ABFD
  FFF22B43  3F6601            rtsd    #4, r6-r6
loc_FFF22B46:
  ; XREF IN: 0xFFF22B39(Code_Near_Jump)
  FFF22B46  6602              mov.l   #0, r2
  FFF22B48  05B580FF          bsr.a   sub_FFF1ABFD  ; XREF OUT: 0xFFF1ABFD:sub_FFF1ABFD
  FFF22B4C  FB4203D60000      mov.l   #byte_D603, r4  ; XREF OUT: 0x0000D603:byte_D603
  FFF22B52  824E              mov.b   r6, 9[r4]
  FFF22B54  3F6601            rtsd    #4, r6-r6

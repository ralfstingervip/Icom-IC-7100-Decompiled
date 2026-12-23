; ============================================================================
; Function: sub_FFF0ADF0
; Address:  0xFFF0ADF0 - 0xFFF0AE2F (size=63 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF0ADF0:
  ; XREF IN: 0xFFF7D768(Data_Offset)
  FFF0ADF0  7EA6              push.l  r6
  FFF0ADF2  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0ADF8  594549            movu.b  49h[r4], r5
  FFF0ADFB  EF16              mov.l   r1, r6
  FFF0ADFD  FD78C5C000        tst     #0C0h, r5
  FFF0AE02  1E                bne.s   loc_FFF0AE08  ; XREF OUT: 0xFFF0AE08:loc_FFF0AE08
  FFF0AE03  F86400            mov.b   #0, [r6]
  FFF0AE06  2E23              bra.b   loc_FFF0AE29  ; XREF OUT: 0xFFF0AE29:loc_FFF0AE29
loc_FFF0AE08:
  ; XREF IN: 0xFFF0AE02(Code_Near_Jump)
  FFF0AE08  6865              shlr    #6, r5
  FFF0AE0A  5B55              movu.b  r5, r5
  FFF0AE0C  66C1              mov.l   #0Ch, r1
  FFF0AE0E  6125              cmp     #2, r5
  FFF0AE10  2013              beq.b   loc_FFF0AE23  ; XREF OUT: 0xFFF0AE23:loc_FFF0AE23
  FFF0AE12  05CB2801          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF0AE16  FB4277C10000      mov.l   #byte_C177, r4  ; XREF OUT: 0x0000C177:byte_C177
  FFF0AE1C  FEC145            movu.b  [r1, r4], r5
  FFF0AE1F  6215              add     #1, r5
  FFF0AE21  5B51              movu.b  r5, r1
loc_FFF0AE23:
  ; XREF IN: 0xFFF0AE10(Code_Near_Jump)
  FFF0AE23  05A6FB00          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0AE27  C361              mov.b   r1, [r6]
loc_FFF0AE29:
  ; XREF IN: 0xFFF0AE06(Code_Near_Jump)
  FFF0AE29  716101            add     #1, r6, r1
  FFF0AE2C  3F6601            rtsd    #4, r6-r6

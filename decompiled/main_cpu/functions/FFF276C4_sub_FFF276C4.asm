; ============================================================================
; Function: sub_FFF276C4
; Address:  0xFFF276C4 - 0xFFF276EB (size=39 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
; ============================================================================

sub_FFF276C4:
  ; XREF IN: 0xFFF847B4(Data_Offset)
  FFF276C4  051960FF          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF276C8  FB4277C10000      mov.l   #byte_C177, r4  ; XREF OUT: 0x0000C177:byte_C177
  FFF276CE  FEC145            movu.b  [r1, r4], r5
  FFF276D1  FB3220D90000      mov.l   #byte_D920, r3  ; XREF OUT: 0x0000D920:byte_D920
  FFF276D7  FB22A2B20000      mov.l   #byte_B2A2, r2  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF276DD  FB426BBAF9FF      mov.l   #(aLsbLsbDUsbUsbD+78h), r4; ""  ; XREF OUT: 0xFFF9BA6B
  FFF276E3  C032              mov.b   [r3], [r2]
  FFF276E5  FEC543            movu.b  [r5, r4], r3
  FFF276E8  802B              mov.b   r3, 1[r2]
  FFF276EA  02                rts

; ============================================================================
; Function: sub_161FC
; Address:  0x000161FC - 0x0001623F (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0x00016393 (sub_1638A) [Code_Near_Call]
; ============================================================================

sub_161FC:
  ; XREF IN: 0x00016393(Code_Near_Call)
  000161FC  FB31FFFF000001    mov     #-1, *(#IFR0)  ; XREF OUT: 0x00000002:MMR_IFR0
  00016203  FB31FFFF000046    mov     #-1, *(#IFR1)  ; XREF OUT: 0x0000008C:MMR_IFR1
  0001620A  E63100000000      mov     #0, *(#IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00016210  E63100000045      mov     #0, *(#IER1)  ; XREF OUT: 0x0000008A:MMR_IER1
  00016216  20                nop
  00016217  20                nop
  00016218  20                nop
  00016219  F03100FF000049    cmp     *(#IVPD) == #255, TC1  ; XREF OUT: 0x00000092:MMR_IVPD
  00016220  66F4              bcc     loc_1622F, !TC1  ; XREF OUT: 0x0001622F:loc_1622F
  00016222  F03100FF00004A    cmp     *(#IVPH) == #255, TC1  ; XREF OUT: 0x00000094:MMR_IVPH
  00016229  3C14              mov     #1, T0
  0001622B  9EE4              xccpart TC1
  0001622D  6164              bcc     loc_16231, TC1  ; XREF OUT: 0x00016231:loc_16231
loc_1622F:
  ; XREF IN: 0x00016220(Code_Near_Jump)
  0001622F  3C04              mov     #0, T0
loc_16231:
  ; XREF IN: 0x0001622D(Code_Near_Jump)
  00016231  E63101000049      mov     #1, *(#IVPD)  ; XREF OUT: 0x00000092:MMR_IVPD
  00016237  E6310100004A      mov     #1, *(#IVPH)  ; XREF OUT: 0x00000094:MMR_IVPH
  0001623D  4804              ret

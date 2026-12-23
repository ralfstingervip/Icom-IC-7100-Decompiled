; ============================================================================
; Function: sub_16437
; Address:  0x00016437 - 0x00016499 (size=98 bytes, chunks=1)
; Callers (1):
;   <- 0x00012EB4 (sub_12E99) [Code_Near_Call]
; Callees (1):
;   -> 0x00016413 (sub_16413) [Code_Near_Call]
; ============================================================================

sub_16437:
  ; XREF IN: 0x00012EB4(Code_Near_Call)
  00016437  4EFF              aadd    #-1, SP
  00016439  224C              mov     T0, AR4
  0001643B  08FFD5            call    sub_16413  ; XREF OUT: 0x00016413:sub_16413
  0001643E  2254              mov     T1, T0
  00016440  08FFD0            call    sub_16413  ; XREF OUT: 0x00016413:sub_16413
  00016443  3C29              mov     #2, AR1
  00016445  12C094            cmpu    AR4 == AR1, TC1
  00016448  21                || nop
  00016449  04641C            bcc     loc_16468, TC1  ; XREF OUT: 0x00016468:loc_16468
  0001644C  7C00039C          sub     #3, AR4, AR1
  00016450  529E              mov     AR1, BRC0
  00016452  3C0A              mov     #0, AR2
  00016454  0E000F            rptb    loc_16466  ; XREF OUT: 0x00016466:loc_16466
  00016457  7DFFFF1A          and     #0FFFFh, AR2, AC1
  0001645B  9080              mov     XAR0, AC0
  0001645D  2410              add     AC1, AC0
  0001645F  900B              mov     AC0, XAR3
  00016461  A461              mov     *AR3, T0
  00016463  08FFAD            call    sub_16413  ; XREF OUT: 0x00016413:sub_16413
loc_16466:
  ; XREF IN: 0x00016454(Data_Informational)
  00016466  401A              add     #1, AR2
loc_16468:
  ; XREF IN: 0x00016449(Code_Near_Jump)
  00016468  7600FF48          mov     #0FFh, T0
  0001646C  08FFA4            call    sub_16413  ; XREF OUT: 0x00016413:sub_16413
  0001646F  46B3              bset    INTM
  00016471  20                nop
  00016472  20                nop
  00016473  20                nop
  00016474  20                nop
  00016475  20                nop
  00016476  A9511C0A          mov     port(#1C0Ah), AR1
  0001647A  EC1E90            bset    @0Fh, AR1
  0001647D  C9511C0A          mov     AR1, port(#1C0Ah)
  00016481  46B2              bclr    INTM
  00016483  E63104003F00      mov     #4, *(#word_7E00)  ; XREF OUT: 0x00007E00:word_7E00
  00016489  E63101003EFF      mov     #1, *(#word_7DFE)  ; XREF OUT: 0x00007DFE:word_7DFE
  0001648F  E63101003F01      mov     #1, *(#word_7E02)  ; XREF OUT: 0x00007E02:word_7E02
  00016495  4E01              aadd    #1, SP
  00016497  4804              ret

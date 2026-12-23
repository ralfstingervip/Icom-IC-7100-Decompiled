; ============================================================================
; Function: sub_ECCB
; Address:  0x0000ECCB - 0x0000ED4B (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0x0000ED61 (sub_ED4B) [Code_Near_Call]
; Callees (3):
;   -> 0x0000EE91 (sub_EE91) [Code_Near_Call]
;   -> 0x0000EE2A (sub_EE2A) [Code_Near_Call]
;   -> 0x0000EBAF (sub_EBAF) [Code_Near_Call]
; ============================================================================

sub_ECCB:
  ; XREF IN: 0x0000ED61(Code_Near_Call)
  0000ECCB  4EFF              aadd    #-1, SP
  0000ECCD  6C00EE91          call    sub_EE91  ; XREF OUT: 0x0000EE91:sub_EE91
  0000ECD1  040473            bcc     loc_ED47, T0 == #0  ; XREF OUT: 0x0000ED47:loc_ED47
  0000ECD4  A931002C10        mov     *(#word_5820), AR1  ; XREF OUT: 0x00005820:word_5820
  0000ECD9  041968            bcc     loc_ED44, AR1 != #0  ; XREF OUT: 0x0000ED44:loc_ED44
  0000ECDC  FB0000FF          mov     #0FFh, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0000ECE0  9048              mov     XSP, XAR0
  0000ECE2  3C14              mov     #1, T0
  0000ECE4  6C00EE2A          call    sub_EE2A  ; XREF OUT: 0x0000EE2A:sub_EE2A
  0000ECE8  A931002C11        mov     *(#word_5822), AR1  ; XREF OUT: 0x00005822:word_5822
  0000ECED  041946            bcc     loc_ED36, AR1 != #0  ; XREF OUT: 0x0000ED36:loc_ED36
  0000ECF0  F00000FF          cmp     IER0 == #255, TC1  ; XREF OUT: 0x00000000:MMR_IER0
  0000ECF4  046450            bcc     loc_ED47, TC1  ; XREF OUT: 0x0000ED47:loc_ED47
  0000ECF7  7600A5A8          mov     #0A5h, AR2
  0000ECFB  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0000ECFD  12A494            cmpu    AR2 < AR1, TC1
  0000ED00  21                || nop
  0000ED01  046424            bcc     loc_ED28, TC1  ; XREF OUT: 0x0000ED28:loc_ED28
  0000ED04  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0000ED06  3D3A              || mov #3, AR2
  0000ED08  1294A4            cmpu    AR1 < AR2, TC1
  0000ED0B  21                || nop
  0000ED0C  046419            bcc     loc_ED28, TC1  ; XREF OUT: 0x0000ED28:loc_ED28
  0000ED0F  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  0000ED11  C931002B69        mov     AR1, *(#word_56D2)  ; XREF OUT: 0x000056D2:word_56D2
  0000ED16  E63101002C10      mov     #1, *(#word_5820)  ; XREF OUT: 0x00005820:word_5820
  0000ED1C  6C00EE91          call    sub_EE91  ; XREF OUT: 0x0000EE91:sub_EE91
  0000ED20  040424            bcc     loc_ED47, T0 == #0  ; XREF OUT: 0x0000ED47:loc_ED47
  0000ED23  08FE89            call    sub_EBAF  ; XREF OUT: 0x0000EBAF:sub_EBAF
  0000ED26  4A1F              b       loc_ED47  ; XREF OUT: 0x0000ED47:loc_ED47
loc_ED28:
  ; XREF IN: 0x0000ED01(Code_Near_Jump), 0x0000ED0C(Code_Near_Jump)
  0000ED28  E63100002C10      mov     #0, *(#word_5820)  ; XREF OUT: 0x00005820:word_5820
  0000ED2E  E63101002C11      mov     #1, *(#word_5822)  ; XREF OUT: 0x00005822:word_5822
  0000ED34  4A11              b       loc_ED47  ; XREF OUT: 0x0000ED47:loc_ED47
loc_ED36:
  ; XREF IN: 0x0000ECED(Code_Near_Jump)
  0000ED36  F00000FF          cmp     IER0 == #255, TC1  ; XREF OUT: 0x00000000:MMR_IER0
  0000ED3A  9664              xcc     TC1
  0000ED3C  E63100002C11      mov     #0, *(#word_5822)  ; XREF OUT: 0x00005822:word_5822
  0000ED42  4A03              b       loc_ED47  ; XREF OUT: 0x0000ED47:loc_ED47
loc_ED44:
  ; XREF IN: 0x0000ECD9(Code_Near_Jump)
  0000ED44  08FE68            call    sub_EBAF  ; XREF OUT: 0x0000EBAF:sub_EBAF
loc_ED47:
  ; XREF IN: 0x0000ECD1(Code_Near_Jump), 0x0000ECF4(Code_Near_Jump), 0x0000ED20(Code_Near_Jump), 0x0000ED26(Code_Near_Jump), 0x0000ED34(Code_Near_Jump), 0x0000ED42(Code_Near_Jump)
  0000ED47  4E01              aadd    #1, SP
  0000ED49  4804              ret

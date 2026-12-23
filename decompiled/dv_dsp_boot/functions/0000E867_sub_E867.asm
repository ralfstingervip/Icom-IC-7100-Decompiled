; ============================================================================
; Function: sub_E867
; Address:  0x0000E867 - 0x0000E8F0 (size=137 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E41B (sub_E406) [Code_Near_Call]
; ============================================================================

sub_E867:
  ; XREF IN: 0x0000E41B(Code_Near_Call)
  0000E867  4EFD              aadd    #-3, SP
  0000E869  4409              mov     hi(AC0), AR1
  0000E86B  18FF19            and     #0FFh, AR1, AC1
  0000E86E  C100              mov     AC1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0000E870  104738            sftl    AC0, #-8, AC1
  0000E873  18FF11            and     #0FFh, AC1, AC1
  0000E876  C102              mov     AC1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0000E878  18FF00            and     #0FFh, AC0, AC0
  0000E87B  C004              mov     AC0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0000E87D  DC51003006        btst    #0, port(#3006h), TC1
  0000E882  6474              bcc     loc_E88C, !TC1  ; XREF OUT: 0x0000E88C:loc_E88C
loc_E884:
  ; XREF IN: 0x0000E889(Code_Near_Jump)
  0000E884  DC51003006        btst    #0, port(#3006h), TC1
  0000E889  0464F8            bcc     loc_E884, TC1  ; XREF OUT: 0x0000E884:loc_E884
loc_E88C:
  ; XREF IN: 0x0000E882(Code_Near_Jump)
  0000E88C  A9513004          mov     port(#3004h), AR1
  0000E890  7DF00099          and     #0F000h, AR1, AR1
  0000E894  1A0399            or      #3, AR1, AR1
  0000E897  C9513004          mov     AR1, port(#3004h)
  0000E89B  FB51D8003009      mov     #-2800h, port(#3009h)
  0000E8A1  E6513A3005        mov     #3Ah, port(#3005h)
loc_E8A6:
  ; XREF IN: 0x0000E8AB(Code_Near_Jump)
  0000E8A6  DC51103006        btst    #1, port(#3006h), TC1
  0000E8AB  0474F8            bcc     loc_E8A6, !TC1  ; XREF OUT: 0x0000E8A6:loc_E8A6
  0000E8AE  DC51003006        btst    #0, port(#3006h), TC1
  0000E8B3  6474              bcc     loc_E8BD, !TC1  ; XREF OUT: 0x0000E8BD:loc_E8BD
loc_E8B5:
  ; XREF IN: 0x0000E8BA(Code_Near_Jump)
  0000E8B5  DC51003006        btst    #0, port(#3006h), TC1
  0000E8BA  0464F8            bcc     loc_E8B5, TC1  ; XREF OUT: 0x0000E8B5:loc_E8B5
loc_E8BD:
  ; XREF IN: 0x0000E8B3(Code_Near_Jump)
  0000E8BD  904B              mov     XSP, XAR3
  0000E8BF  160029            mov     #2, BRC0
  0000E8C2  0E0025            rptb    loc_E8EA  ; XREF OUT: 0x0000E8EA:loc_E8EA
  0000E8C5  A061              mov     *AR3, AC0
  0000E8C7  100708            sftl    AC0, #8
  0000E8CA  C0513009          mov     AC0, port(#3009h)
  0000E8CE  E6513A3005        mov     #3Ah, port(#3005h)
loc_E8D3:
  ; XREF IN: 0x0000E8D8(Code_Near_Jump)
  0000E8D3  DC51103006        btst    #1, port(#3006h), TC1
  0000E8D8  0474F8            bcc     loc_E8D3, !TC1  ; XREF OUT: 0x0000E8D3:loc_E8D3
  0000E8DB  DC51003006        btst    #0, port(#3006h), TC1
  0000E8E0  6474              bcc     loc_E8EA, !TC1  ; XREF OUT: 0x0000E8EA:loc_E8EA
loc_E8E2:
  ; XREF IN: 0x0000E8E7(Code_Near_Jump)
  0000E8E2  DC51003006        btst    #0, port(#3006h), TC1
  0000E8E7  0464F8            bcc     loc_E8E2, TC1  ; XREF OUT: 0x0000E8E2:loc_E8E2
loc_E8EA:
  ; XREF IN: 0x0000E8E0(Code_Near_Jump), 0x0000E8C2(Data_Informational)
  0000E8EA  B463              amar    *AR3+
  0000E8EC  4E03              aadd    #3, SP
  0000E8EE  4804              ret

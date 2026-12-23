; ============================================================================
; Function: sub_26DB0
; Address:  0x00026DB0 - 0x00026DCF (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0x0002902A (sub_28FF2) [Code_Near_Call]
; ============================================================================

sub_26DB0:
  ; XREF IN: 0x0002902A(Code_Near_Call)
  00026DB0  224A              mov     T0, AR2
  00026DB2  3C01              mov     #0, AC1
  00026DB4  043A13            bcc     loc_26DCA, AR2 <= #0  ; XREF OUT: 0x00026DCA:loc_26DCA
  00026DB7  421A              sub     #1, AR2
  00026DB9  52AE              mov     AR2, BRC0
  00026DBB  4A87              rptblocal loc_26DC6  ; XREF OUT: 0x00026DC6:loc_26DC6
  00026DBD  3D04              || mov #0, T0
  00026DBF  8A24              mov     *AR1+, AR2
  00026DC1  1AB0              || mov *AR0+ << #16, AC0
  00026DC3  12A040            cmp     AR2 == T0, TC1
loc_26DC6:
  ; XREF IN: 0x00026DBB(Data_Informational)
  00026DC6  2E01              max     AC0, AC1
  00026DC8  9EE4              xccpart TC1
loc_26DCA:
  ; XREF IN: 0x00026DB4(Code_Near_Jump)
  00026DCA  105900            mant    AC1, AC1
  00026DCD  4804              ret

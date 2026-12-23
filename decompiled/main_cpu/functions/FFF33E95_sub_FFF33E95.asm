; ============================================================================
; Function: sub_FFF33E95
; Address:  0xFFF33E95 - 0xFFF33EE9 (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E5A (sub_FFF28C7C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4F987 (sub_FFF4F987) [Code_Near_Call]
;   -> 0xFFF4FAB6 (sub_FFF4FAB6) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF33E95:
  ; XREF IN: 0xFFF28E5A(Code_Near_Call)
  FFF33E95  6E69              pushm   r6-r9
  FFF33E97  6040              sub     #4, sp
  FFF33E99  6608              mov.l   #0, r8
  FFF33E9B  EF89              mov.l   r8, r9
  FFF33E9D  FB7280220000      mov.l   #byte_2280, r7  ; XREF OUT: 0x00002280:byte_2280
  FFF33EA3  FB6260220000      mov.l   #byte_2260, r6  ; XREF OUT: 0x00002260:byte_2260
loc_FFF33EA9:
  ; XREF IN: 0xFFF33EDA(Code_Near_Jump)
  FFF33EA9  5865              movu.b  [r6], r5
  FFF33EAB  7555FF            cmp     #-1, r5
  FFF33EAE  2123              bne.b   loc_FFF33ED1  ; XREF OUT: 0xFFF33ED1:loc_FFF33ED1
  FFF33EB0  EF91              mov.l   r9, r1
  FFF33EB2  05D5BA01          bsr.a   sub_FFF4F987  ; XREF OUT: 0xFFF4F987:sub_FFF4F987
  FFF33EB6  5875              movu.b  [r7], r5
  FFF33EB8  E301              mov.l   r1, 4+var_4[sp]
  FFF33EBA  6105              cmp     #0, r5
  FFF33EBC  2015              beq.b   loc_FFF33ED1  ; XREF OUT: 0xFFF33ED1:loc_FFF33ED1
  FFF33EBE  5805              movu.b  4+var_4[sp], r5
  FFF33EC0  6105              cmp     #0, r5
  FFF33EC2  200F              beq.b   loc_FFF33ED1  ; XREF OUT: 0xFFF33ED1:loc_FFF33ED1
  FFF33EC4  EC02              mov.l   4+var_4[sp], r2
  FFF33EC6  F87400            mov.b   #0, [r7]
  FFF33EC9  EF61              mov.l   r6, r1
  FFF33ECB  05EBBB01          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF33ECF  6618              mov.l   #1, r8
loc_FFF33ED1:
  ; XREF IN: 0xFFF33EAE(Code_Near_Jump), 0xFFF33EBC(Code_Near_Jump), 0xFFF33EC2(Code_Near_Jump)
  FFF33ED1  6219              add     #1, r9
  FFF33ED3  716610            add     #10h, r6, r6
  FFF33ED6  6217              add     #1, r7
  FFF33ED8  6129              cmp     #2, r9
  FFF33EDA  29CF              blt.b   loc_FFF33EA9  ; XREF OUT: 0xFFF33EA9:loc_FFF33EA9
  FFF33EDC  6108              cmp     #0, r8
  FFF33EDE  10                beq.s   loc_FFF33EE6  ; XREF OUT: 0xFFF33EE6:loc_FFF33EE6
  FFF33EDF  05299F01          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF33EE3  3F6905            rtsd    #14h, r6-r9
loc_FFF33EE6:
  ; XREF IN: 0xFFF33EDE(Code_Near_Jump)
  FFF33EE6  3F6905            rtsd    #14h, r6-r9

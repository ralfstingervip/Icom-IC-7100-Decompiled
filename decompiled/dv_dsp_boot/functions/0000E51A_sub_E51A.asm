; ============================================================================
; Function: sub_E51A
; Address:  0x0000E51A - 0x0000E55F (size=69 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F12D (sub_F0FE) [Code_Near_Call]
; Callees (7):
;   -> 0x0000E7E9 (sub_E7E9) [Code_Near_Call]
;   -> 0x0000E635 (sub_E635) [Code_Near_Call]
;   -> 0x0000E69C (sub_E69C) [Code_Near_Call]
;   -> 0x0000E828 (sub_E828) [Code_Near_Call]
;   -> 0x0000ED75 (sub_ED75) [Code_Near_Call]
;   -> 0x0000E4DE (sub_E4DE) [Code_Near_Call]
;   -> 0x0000ED4B (sub_ED4B) [Code_Near_Call]
; ============================================================================

sub_E51A:
  ; XREF IN: 0x0000F12D(Code_Near_Call)
  0000E51A  5066              psh     T2
  0000E51C  2246              mov     T0, T2
  0000E51E  6C00E7E9          call    sub_E7E9  ; XREF OUT: 0x0000E7E9:sub_E7E9
  0000E522  3C04              mov     #0, T0
  0000E524  6C00E635          call    sub_E635  ; XREF OUT: 0x0000E635:sub_E635
  0000E528  6C00E69C          call    sub_E69C  ; XREF OUT: 0x0000E69C:sub_E69C
  0000E52C  EC0048            btst    @0, T0, TC1
  0000E52F  6574              bcc     loc_E53B, !TC1  ; XREF OUT: 0x0000E53B:loc_E53B
loc_E531:
  ; XREF IN: 0x0000E538(Code_Near_Jump)
  0000E531  6C00E69C          call    sub_E69C  ; XREF OUT: 0x0000E69C:sub_E69C
  0000E535  EC0048            btst    @0, T0, TC1
  0000E538  0464F6            bcc     loc_E531, TC1  ; XREF OUT: 0x0000E531:loc_E531
loc_E53B:
  ; XREF IN: 0x0000E52F(Code_Near_Jump)
  0000E53B  6C00E828          call    sub_E828  ; XREF OUT: 0x0000E828:sub_E828
  0000E53F  EC31BE002C18      amar    *(#word_5830), XAR3  ; XREF OUT: 0x00005830:word_5830
  0000E545  4C88              rpt     #88h
  0000E547  E66300            mov     #0, *AR3+
  0000E54A  E63103002CA0      mov     #3, *(#word_5940)  ; XREF OUT: 0x00005940:word_5940
  0000E550  6396              bcc     loc_E559, T2 != #0  ; XREF OUT: 0x0000E559:loc_E559
  0000E552  6C00ED75          call    sub_ED75  ; XREF OUT: 0x0000ED75:sub_ED75
  0000E556  08FF85            call    sub_E4DE  ; XREF OUT: 0x0000E4DE:sub_E4DE
loc_E559:
  ; XREF IN: 0x0000E550(Code_Near_Jump), 0x0000E55D(Code_Near_Jump)
  0000E559  6C00ED4B          call    sub_ED4B  ; XREF OUT: 0x0000ED4B:sub_ED4B
  0000E55D  4A7A              b       loc_E559  ; XREF OUT: 0x0000E559:loc_E559

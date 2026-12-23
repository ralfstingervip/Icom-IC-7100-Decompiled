; ============================================================================
; Function: sub_FFF47F2A
; Address:  0xFFF47F2A - 0xFFF47FB5 (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47C61 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47FEF (sub_FFF47FE7) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF480C4 (sub_FFF480C4) [Code_Near_Call]
;   -> 0xFFF48109 (sub_FFF48109) [Code_Near_Call]
;   -> 0xFFF48131 (sub_FFF48131) [Code_Near_Call]
;   -> 0xFFF48264 (sub_FFF48264) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF47F2A:
  ; XREF IN: 0xFFF47C61(Code_Near_Call), 0xFFF47FEF(Code_Near_Call)
  FFF47F2A  6E6A              pushm   r6-r10
  FFF47F2C  FBA2A2E20000      mov.l   #byte_E2A2, r10  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF47F32  EF39              mov.l   r3, r9
  FFF47F34  EF17              mov.l   r1, r7
  FFF47F36  EF26              mov.l   r2, r6
  FFF47F38  EFA1              mov.l   r10, r1
  FFF47F3A  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF47F40  754313            mov.l   #13h, r3
  FFF47F43  EF48              mov.l   r4, r8
  FFF47F45  7F8F              smovf
  FFF47F47  EF71              mov.l   r7, r1
  FFF47F49  5B62              movu.b  r6, r2
  FFF47F4B  397901            bsr.w   sub_FFF480C4  ; XREF OUT: 0xFFF480C4:sub_FFF480C4
  FFF47F4E  6111              cmp     #1, r1
  FFF47F50  205E              beq.b   loc_FFF47FAE  ; XREF OUT: 0xFFF47FAE:loc_FFF47FAE
  FFF47F52  754356            mov.l   #56h, r3 ; 'V'
  FFF47F55  6662              mov.l   #6, r2
  FFF47F57  EF71              mov.l   r7, r1
  FFF47F59  39B001            bsr.w   sub_FFF48109  ; XREF OUT: 0xFFF48109:sub_FFF48109
  FFF47F5C  6111              cmp     #1, r1
  FFF47F5E  1A                bne.s   loc_FFF47F68  ; XREF OUT: 0xFFF47F68:loc_FFF47F68
  FFF47F5F  6108              cmp     #0, r8
  FFF47F61  204D              beq.b   loc_FFF47FAE  ; XREF OUT: 0xFFF47FAE:loc_FFF47FAE
  FFF47F63  F88401            mov.b   #1, [r8]
  FFF47F66  2E48              bra.b   loc_FFF47FAE  ; XREF OUT: 0xFFF47FAE:loc_FFF47FAE
loc_FFF47F68:
  ; XREF IN: 0xFFF47F5E(Code_Near_Jump)
  FFF47F68  6612              mov.l   #1, r2
  FFF47F6A  EF71              mov.l   r7, r1
  FFF47F6C  39C501            bsr.w   sub_FFF48131  ; XREF OUT: 0xFFF48131:sub_FFF48131
  FFF47F6F  6111              cmp     #1, r1
  FFF47F71  203D              beq.b   loc_FFF47FAE  ; XREF OUT: 0xFFF47FAE:loc_FFF47FAE
  FFF47F73  6632              mov.l   #3, r2
  FFF47F75  EF71              mov.l   r7, r1
  FFF47F77  39ED02            bsr.w   sub_FFF48264  ; XREF OUT: 0xFFF48264:sub_FFF48264
  FFF47F7A  6111              cmp     #1, r1
  FFF47F7C  2032              beq.b   loc_FFF47FAE  ; XREF OUT: 0xFFF47FAE:loc_FFF47FAE
  FFF47F7E  6108              cmp     #0, r8
  FFF47F80  2013              beq.b   loc_FFF47F93  ; XREF OUT: 0xFFF47F93:loc_FFF47F93
  FFF47F82  754341            mov.l   #41h, r3 ; 'A'
  FFF47F85  6662              mov.l   #6, r2
  FFF47F87  EF71              mov.l   r7, r1
  FFF47F89  398001            bsr.w   sub_FFF48109  ; XREF OUT: 0xFFF48109:sub_FFF48109
  FFF47F8C  6111              cmp     #1, r1
  FFF47F8E  2120              bne.b   loc_FFF47FAE  ; XREF OUT: 0xFFF47FAE:loc_FFF47FAE
  FFF47F90  F88402            mov.b   #2, [r8]
loc_FFF47F93:
  ; XREF IN: 0xFFF47F80(Code_Near_Jump)
  FFF47F93  6606              mov.l   #0, r6
  FFF47F95  EFA1              mov.l   r10, r1
  FFF47F97  754313            mov.l   #13h, r3
  FFF47F9A  EF92              mov.l   r9, r2
  FFF47F9C  055F3603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47FA0  6101              cmp     #0, r1
  FFF47FA2  200E              beq.b   loc_FFF47FB0  ; XREF OUT: 0xFFF47FB0:loc_FFF47FB0
  FFF47FA4  EFA2              mov.l   r10, r2
  FFF47FA6  754313            mov.l   #13h, r3
  FFF47FA9  EF91              mov.l   r9, r1
  FFF47FAB  7F8F              smovf
  FFF47FAD  0B                bra.s   loc_FFF47FB0  ; XREF OUT: 0xFFF47FB0:loc_FFF47FB0
loc_FFF47FAE:
  ; XREF IN: 0xFFF47F50(Code_Near_Jump), 0xFFF47F61(Code_Near_Jump), 0xFFF47F66(Code_Near_Jump), 0xFFF47F71(Code_Near_Jump), 0xFFF47F7C(Code_Near_Jump), 0xFFF47F8E(Code_Near_Jump)
  FFF47FAE  6616              mov.l   #1, r6
loc_FFF47FB0:
  ; XREF IN: 0xFFF47FA2(Code_Near_Jump), 0xFFF47FAD(Code_Near_Jump)
  FFF47FB0  EF61              mov.l   r6, r1
  FFF47FB2  3F6A05            rtsd    #14h, r6-r10

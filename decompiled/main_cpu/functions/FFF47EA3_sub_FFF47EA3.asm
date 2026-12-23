; ============================================================================
; Function: sub_FFF47EA3
; Address:  0xFFF47EA3 - 0xFFF47F2A (size=135 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47CC5 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF48023 (sub_FFF4801B) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF480C4 (sub_FFF480C4) [Code_Near_Call]
;   -> 0xFFF48109 (sub_FFF48109) [Code_Near_Call]
;   -> 0xFFF48131 (sub_FFF48131) [Code_Near_Call]
;   -> 0xFFF48264 (sub_FFF48264) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF47EA3:
  ; XREF IN: 0xFFF47CC5(Code_Near_Call), 0xFFF48023(Code_Near_Call)
  FFF47EA3  6E6A              pushm   r6-r10
  FFF47EA5  FBA2A2E20000      mov.l   #byte_E2A2, r10  ; XREF OUT: 0x0000E2A2:byte_E2A2
  FFF47EAB  EF39              mov.l   r3, r9
  FFF47EAD  EF17              mov.l   r1, r7
  FFF47EAF  EF26              mov.l   r2, r6
  FFF47EB1  EFA1              mov.l   r10, r1
  FFF47EB3  FB2291CCF9FF      mov.l   #unk_FFF9CC91, r2  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF47EB9  754313            mov.l   #13h, r3
  FFF47EBC  EF48              mov.l   r4, r8
  FFF47EBE  7F8F              smovf
  FFF47EC0  EF71              mov.l   r7, r1
  FFF47EC2  5B62              movu.b  r6, r2
  FFF47EC4  390002            bsr.w   sub_FFF480C4  ; XREF OUT: 0xFFF480C4:sub_FFF480C4
  FFF47EC7  6111              cmp     #1, r1
  FFF47EC9  205C              beq.b   loc_FFF47F25  ; XREF OUT: 0xFFF47F25:loc_FFF47F25
  FFF47ECB  754330            mov.l   #30h, r3 ; '0'
  FFF47ECE  6662              mov.l   #6, r2
  FFF47ED0  EF71              mov.l   r7, r1
  FFF47ED2  393702            bsr.w   sub_FFF48109  ; XREF OUT: 0xFFF48109:sub_FFF48109
  FFF47ED5  6111              cmp     #1, r1
  FFF47ED7  2048              beq.b   loc_FFF47F1F  ; XREF OUT: 0xFFF47F1F:loc_FFF47F1F
  FFF47ED9  754336            mov.l   #36h, r3 ; '6'
  FFF47EDC  6662              mov.l   #6, r2
  FFF47EDE  EF71              mov.l   r7, r1
  FFF47EE0  392902            bsr.w   sub_FFF48109  ; XREF OUT: 0xFFF48109:sub_FFF48109
  FFF47EE3  6111              cmp     #1, r1
  FFF47EE5  203A              beq.b   loc_FFF47F1F  ; XREF OUT: 0xFFF47F1F:loc_FFF47F1F
  FFF47EE7  6622              mov.l   #2, r2
  FFF47EE9  EF71              mov.l   r7, r1
  FFF47EEB  394602            bsr.w   sub_FFF48131  ; XREF OUT: 0xFFF48131:sub_FFF48131
  FFF47EEE  6111              cmp     #1, r1
  FFF47EF0  2035              beq.b   loc_FFF47F25  ; XREF OUT: 0xFFF47F25:loc_FFF47F25
  FFF47EF2  6642              mov.l   #4, r2
  FFF47EF4  EF71              mov.l   r7, r1
  FFF47EF6  396E03            bsr.w   sub_FFF48264  ; XREF OUT: 0xFFF48264:sub_FFF48264
  FFF47EF9  6111              cmp     #1, r1
  FFF47EFB  202A              beq.b   loc_FFF47F25  ; XREF OUT: 0xFFF47F25:loc_FFF47F25
  FFF47EFD  6108              cmp     #0, r8
  FFF47EFF  14                beq.s   loc_FFF47F03  ; XREF OUT: 0xFFF47F03:loc_FFF47F03
  FFF47F00  F88402            mov.b   #2, [r8]
loc_FFF47F03:
  ; XREF IN: 0xFFF47EFF(Code_Near_Jump)
  FFF47F03  EFA1              mov.l   r10, r1
  FFF47F05  754313            mov.l   #13h, r3
  FFF47F08  EF92              mov.l   r9, r2
  FFF47F0A  05F13603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF47F0E  6101              cmp     #0, r1
  FFF47F10  12                beq.s   loc_FFF47F1A  ; XREF OUT: 0xFFF47F1A:loc_FFF47F1A
  FFF47F11  EFA2              mov.l   r10, r2
  FFF47F13  754313            mov.l   #13h, r3
  FFF47F16  EF91              mov.l   r9, r1
  FFF47F18  7F8F              smovf
loc_FFF47F1A:
  ; XREF IN: 0xFFF47F10(Code_Near_Jump)
  FFF47F1A  6601              mov.l   #0, r1
  FFF47F1C  3F6A05            rtsd    #14h, r6-r10
loc_FFF47F1F:
  ; XREF IN: 0xFFF47ED7(Code_Near_Jump), 0xFFF47EE5(Code_Near_Jump)
  FFF47F1F  6108              cmp     #0, r8
  FFF47F21  14                beq.s   loc_FFF47F25  ; XREF OUT: 0xFFF47F25:loc_FFF47F25
  FFF47F22  F88401            mov.b   #1, [r8]
loc_FFF47F25:
  ; XREF IN: 0xFFF47EC9(Code_Near_Jump), 0xFFF47EF0(Code_Near_Jump), 0xFFF47EFB(Code_Near_Jump), 0xFFF47F21(Code_Near_Jump)
  FFF47F25  6611              mov.l   #1, r1
  FFF47F27  3F6A05            rtsd    #14h, r6-r10

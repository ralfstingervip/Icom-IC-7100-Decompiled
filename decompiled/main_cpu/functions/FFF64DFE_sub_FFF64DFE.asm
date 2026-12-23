; ============================================================================
; Function: sub_FFF64DFE
; Address:  0xFFF64DFE - 0xFFF64E34 (size=87 bytes, chunks=3)
; Callers (13):
;   <- 0xFFF1CD08 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF28E6E (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF290FD (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF2926D (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF654A3 (sub_FFF65480) [Code_Near_Jump]
;   <- 0xFFF65512 (sub_FFF654BE) [Code_Near_Jump]
;   <- 0xFFF65529 (sub_FFF654BE) [Code_Near_Jump]
;   <- 0xFFF65571 (sub_FFF654BE) [Code_Near_Jump]
;   <- 0xFFF65671 (sub_FFF654BE) [Code_Near_Jump]
;   <- 0xFFF6569E (sub_FFF654BE) [Code_Near_Jump]
;   <- 0xFFF65717 (sub_FFF654BE) [Code_Near_Jump]
;   <- 0xFFF6572D (sub_FFF654BE) [Code_Near_Jump]
;   <- 0xFFF6576B (sub_FFF654BE) [Code_Near_Jump]
; Callees (13):
;   -> 0xFFF64B25 (sub_FFF64B25) [Code_Near_Call]
;   -> 0xFFF65922 (sub_FFF65922) [Code_Near_Call]
;   -> 0xFFF68B7F (sub_FFF68B7F) [Code_Near_Call]
;   -> 0xFFF68976 (sub_FFF68976) [Code_Near_Call]
;   -> 0xFFF68757 (sub_FFF68757) [Code_Near_Call]
;   -> 0xFFF6515E (sub_FFF6515E) [Code_Near_Call]
;   -> 0xFFF6637D (sub_FFF6637D) [Code_Near_Call]
;   -> 0xFFF6760A (sub_FFF6760A) [Code_Near_Call]
;   -> 0xFFF68448 (sub_FFF68448) [Code_Near_Call]
;   -> 0xFFF6846E (sub_FFF6846E) [Code_Near_Call]
;   -> 0xFFF6DA93 (sub_FFF6DA93) [Code_Near_Call]
;   -> 0xFFF6EF1D (sub_FFF6EF1D) [Code_Near_Call]
;   -> 0xFFF70000 (sub_FFF70000) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF64DFE..0xFFF64E34 ---
sub_FFF64DFE:
  ; XREF IN: 0xFFF1CD08(Code_Near_Call), 0xFFF28E6E(Code_Near_Call), 0xFFF290FD(Code_Near_Call), 0xFFF2926D(Code_Near_Call)
  FFF64DFE  3927FD            bsr.w   sub_FFF64B25  ; XREF OUT: 0xFFF64B25:sub_FFF64B25
  FFF64E01  6611              mov.l   #1, r1
  FFF64E03  391F0B            bsr.w   sub_FFF65922  ; XREF OUT: 0xFFF65922:sub_FFF65922
  FFF64E06  05793D00          bsr.a   sub_FFF68B7F  ; XREF OUT: 0xFFF68B7F:sub_FFF68B7F
  FFF64E0A  056C3B00          bsr.a   sub_FFF68976  ; XREF OUT: 0xFFF68976:sub_FFF68976
  FFF64E0E  05493900          bsr.a   sub_FFF68757  ; XREF OUT: 0xFFF68757:sub_FFF68757
  FFF64E12  394C03            bsr.w   sub_FFF6515E  ; XREF OUT: 0xFFF6515E:sub_FFF6515E
  FFF64E15  05681500          bsr.a   sub_FFF6637D  ; XREF OUT: 0xFFF6637D:sub_FFF6637D
  FFF64E19  05F12700          bsr.a   sub_FFF6760A  ; XREF OUT: 0xFFF6760A:sub_FFF6760A
  FFF64E1D  052B3600          bsr.a   sub_FFF68448  ; XREF OUT: 0xFFF68448:sub_FFF68448
  FFF64E21  054D3600          bsr.a   sub_FFF6846E  ; XREF OUT: 0xFFF6846E:sub_FFF6846E
  FFF64E25  056E8C00          bsr.a   sub_FFF6DA93  ; XREF OUT: 0xFFF6DA93:sub_FFF6DA93
  FFF64E29  05F4A000          bsr.a   sub_FFF6EF1D  ; XREF OUT: 0xFFF6EF1D:sub_FFF6EF1D
  FFF64E2D  05D3B100          bsr.a   sub_FFF70000  ; XREF OUT: 0xFFF70000:sub_FFF70000
  FFF64E31  383106            bra.w   loc_FFF65462  ; XREF OUT: 0xFFF65462:loc_FFF65462
; --- Chunk 0xFFF65462..0xFFF65480 ---
loc_FFF65462:
  ; XREF IN: 0xFFF64E31(Code_Near_Jump)
  FFF65462  6E67              pushm   r6-r7
  FFF65464  6040              sub     #4, sp
  FFF65466  FB72291A0100      mov.l   #byte_11A29, r7  ; XREF OUT: 0x00011A29:byte_11A29
  FFF6546C  5875              movu.b  [r7], r5
  FFF6546E  61A5              cmp     #0Ah, r5
  FFF65470  2505              bleu.b  loc_FFF65475  ; XREF OUT: 0xFFF65475:loc_FFF65475
  FFF65472  380B03            bra.w   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
loc_FFF65475:
  ; XREF IN: 0xFFF65470(Code_Near_Jump)
  FFF65475  FBE210FCF9FF      mov.l   #unk_FFF9FC10, r14  ; XREF OUT: 0xFFF9FC10:unk_FFF9FC10
  FFF6547B  FE55EE            mov.w   [r5, r14], r14
  FFF6547E  7F4E              bra.l   r14
; --- Chunk 0xFFF6577D..0xFFF65780 ---
loc_FFF6577D:
  ; XREF IN: 0xFFF65472(Code_Near_Jump), 0xFFF654A3(Code_Near_Jump), 0xFFF65512(Code_Near_Jump), 0xFFF65529(Code_Near_Jump), 0xFFF65571(Code_Near_Jump), 0xFFF65671(Code_Near_Jump), 0xFFF6569E(Code_Near_Jump), 0xFFF65717(Code_Near_Jump), ... (+2)
  FFF6577D  3F6703            rtsd    #0Ch, r6-r7

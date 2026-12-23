; ============================================================================
; Function: sub_FFF442C2
; Address:  0xFFF442C2 - 0xFFF442F7 (size=53 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DD1 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F4E (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290B3 (sub_FFF28FBC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF45457 (sub_FFF45457) [Code_Near_Call]
;   -> 0xFFF44226 (sub_FFF44226) [Code_Near_Call]
;   -> 0xFFF4475F (sub_FFF4475F) [Code_Near_Jump]
; ============================================================================

sub_FFF442C2:
  ; XREF IN: 0xFFF28DD1(Code_Near_Call), 0xFFF28F4E(Code_Near_Call), 0xFFF290B3(Code_Near_Call)
  FFF442C2  FB3283DB0000      mov.l   #byte_DB83, r3  ; XREF OUT: 0x0000DB83:byte_DB83
  FFF442C8  5835              movu.b  [r3], r5
  FFF442CA  FD78C5F800        tst     #0F8h, r5
  FFF442CF  2025              beq.b   loc_FFF442F4  ; XREF OUT: 0xFFF442F4:loc_FFF442F4
  FFF442D1  6475              and     #7, r5
  FFF442D3  C335              mov.b   r5, [r3]
  FFF442D5  05821100          bsr.a   sub_FFF45457  ; XREF OUT: 0xFFF45457:sub_FFF45457
  FFF442D9  6101              cmp     #0, r1
  FFF442DB  2011              beq.b   loc_FFF442EC  ; XREF OUT: 0xFFF442EC:loc_FFF442EC
  FFF442DD  FB52CCE90000      mov.l   #byte_E9CC, r5  ; XREF OUT: 0x0000E9CC:byte_E9CC
  FFF442E3  5855              movu.b  [r5], r5
  FFF442E5  6105              cmp     #0, r5
  FFF442E7  1D                bne.s   loc_FFF442EC  ; XREF OUT: 0xFFF442EC:loc_FFF442EC
  FFF442E8  393EFF            bsr.w   sub_FFF44226  ; XREF OUT: 0xFFF44226:sub_FFF44226
  FFF442EB  09                bra.s   loc_FFF442F4  ; XREF OUT: 0xFFF442F4:loc_FFF442F4
loc_FFF442EC:
  ; XREF IN: 0xFFF442DB(Code_Near_Jump), 0xFFF442E7(Code_Near_Jump)
  FFF442EC  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF442F2  F05F              bclr    #7, [r5].b
loc_FFF442F4:
  ; XREF IN: 0xFFF442CF(Code_Near_Jump), 0xFFF442EB(Code_Near_Jump)
  FFF442F4  386B04            bra.w   sub_FFF4475F  ; XREF OUT: 0xFFF4475F:sub_FFF4475F

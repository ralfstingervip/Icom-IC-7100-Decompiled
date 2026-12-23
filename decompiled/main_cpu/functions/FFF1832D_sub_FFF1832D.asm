; ============================================================================
; Function: sub_FFF1832D
; Address:  0xFFF1832D - 0xFFF18362 (size=139 bytes, chunks=2)
; Callers (5):
;   <- 0xFFF1BE12 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1CE3A (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28DE9 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F66 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290CB (sub_FFF28FBC) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF36740 (sub_FFF36740) [Code_Near_Call]
;   -> 0xFFF1876A (sub_FFF1876A) [Code_Near_Call]
;   -> 0xFFF18866 (sub_FFF18866) [Code_Near_Call]
;   -> 0xFFF1892A (sub_FFF1892A) [Code_Near_Call]
;   -> 0xFFF189E9 (sub_FFF189E9) [Code_Near_Call]
;   -> 0xFFF19816 (sub_FFF19816) [Code_Near_Call]
;   -> 0xFFF19830 (sub_FFF19830) [Code_Near_Call]
;   -> 0xFFF18B18 (sub_FFF18B18) [Code_Near_Call]
;   -> 0xFFF196F3 (sub_FFF196F3) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF1832D..0xFFF18362 ---
sub_FFF1832D:
  ; XREF IN: 0xFFF1BE12(Code_Near_Call), 0xFFF1CE3A(Code_Near_Call), 0xFFF28DE9(Code_Near_Call), 0xFFF28F66(Code_Near_Call), 0xFFF290CB(Code_Near_Call)
  FFF1832D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF18333  F455              btst    #5, [r5].b
  FFF18335  2020              beq.b   loc_FFF18355  ; XREF OUT: 0xFFF18355:loc_FFF18355
  FFF18337  F05D              bclr    #5, [r5].b
  FFF18339  0507E401          bsr.a   sub_FFF36740  ; XREF OUT: 0xFFF36740:sub_FFF36740
  FFF1833D  392D04            bsr.w   sub_FFF1876A  ; XREF OUT: 0xFFF1876A:sub_FFF1876A
  FFF18340  392605            bsr.w   sub_FFF18866  ; XREF OUT: 0xFFF18866:sub_FFF18866
  FFF18343  39E705            bsr.w   sub_FFF1892A  ; XREF OUT: 0xFFF1892A:sub_FFF1892A
  FFF18346  39A306            bsr.w   sub_FFF189E9  ; XREF OUT: 0xFFF189E9:sub_FFF189E9
  FFF18349  39CD14            bsr.w   sub_FFF19816  ; XREF OUT: 0xFFF19816:sub_FFF19816
  FFF1834C  39E414            bsr.w   sub_FFF19830  ; XREF OUT: 0xFFF19830:sub_FFF19830
  FFF1834F  39C907            bsr.w   sub_FFF18B18  ; XREF OUT: 0xFFF18B18:sub_FFF18B18
  FFF18352  39A113            bsr.w   sub_FFF196F3  ; XREF OUT: 0xFFF196F3:sub_FFF196F3
loc_FFF18355:
  ; XREF IN: 0xFFF18335(Code_Near_Jump)
  FFF18355  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1835B  F452              btst    #2, [r5].b
  FFF1835D  14                beq.s   loc_FFF18361  ; XREF OUT: 0xFFF18361:loc_FFF18361
  FFF1835E  387605            bra.w   loc_FFF188D4  ; XREF OUT: 0xFFF188D4:loc_FFF188D4
loc_FFF18361:
  ; XREF IN: 0xFFF1835D(Code_Near_Jump)
  FFF18361  02                rts
; --- Chunk 0xFFF188D4..0xFFF1892A ---
loc_FFF188D4:
  ; XREF IN: 0xFFF1835E(Code_Near_Jump)
  FFF188D4  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF188DA  FB32B7D50000      mov.l   #byte_D5B7, r3  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF188E0  594533            movu.b  33h[r4], r5
  FFF188E3  5834              movu.b  [r3], r4
  FFF188E5  6114              cmp     #1, r4
  FFF188E7  1A                bne.s   loc_FFF188F1  ; XREF OUT: 0xFFF188F1:loc_FFF188F1
  FFF188E8  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF188EE  5955B2            movu.b  0B2h[r5], r5
loc_FFF188F1:
  ; XREF IN: 0xFFF188E7(Code_Near_Jump)
  FFF188F1  FB1250340000      mov.l   #byte_3450, r1  ; XREF OUT: 0x00003450:byte_3450
  FFF188F7  B994              movu.w  0Ch[r1], r4
  FFF188F9  6C25              shll    #2, r5
  FFF188FB  FF0245            sub     r4, r5, r2
  FFF188FE  DF22              mov.w   r2, r2
  FFF18900  755280            cmp     #-80h, r2
  FFF18903  2907              blt.b   loc_FFF1890A  ; XREF OUT: 0xFFF1890A:loc_FFF1890A
  FFF18905  71457F            add     #7Fh, r4, r5
  FFF18908  2E13              bra.b   loc_FFF1891B  ; XREF OUT: 0xFFF1891B:loc_FFF1891B
loc_FFF1890A:
  ; XREF IN: 0xFFF18903(Code_Near_Jump)
  FFF1890A  750280            cmp     #-80h, r2
  FFF1890D  2A06              bgt.b   loc_FFF18913  ; XREF OUT: 0xFFF18913:loc_FFF18913
  FFF1890F  714581            add     #-7Fh, r4, r5
  FFF18912  09                bra.s   loc_FFF1891B  ; XREF OUT: 0xFFF1891B:loc_FFF1891B
loc_FFF18913:
  ; XREF IN: 0xFFF1890D(Code_Near_Jump)
  FFF18913  FB32ABD50000      mov.l   #byte_D5AB, r3  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF18919  F03A              bclr    #2, [r3].b
loc_FFF1891B:
  ; XREF IN: 0xFFF18908(Code_Near_Jump), 0xFFF18912(Code_Near_Jump)
  FFF1891B  5F55              movu.w  r5, r5
  FFF1891D  4745              cmp     r4, r5
  FFF1891F  12                beq.s   loc_FFF18929  ; XREF OUT: 0xFFF18929:loc_FFF18929
  FFF18920  FB4EC08008        mov.l   #byte_880C0, r4  ; XREF OUT: 0x000880C0:byte_880C0
  FFF18925  D345              mov.w   r5, [r4]
  FFF18927  9195              mov.w   r5, 0Ch[r1]
loc_FFF18929:
  ; XREF IN: 0xFFF1891F(Code_Near_Jump)
  FFF18929  02                rts

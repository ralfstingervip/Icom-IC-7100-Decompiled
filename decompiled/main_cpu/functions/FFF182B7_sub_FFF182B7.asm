; ============================================================================
; Function: sub_FFF182B7
; Address:  0xFFF182B7 - 0xFFF182DB (size=36 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1762E (sub_FFF17626) [Code_Near_Jump]
;   <- 0xFFF1C72F (sub_FFF1C721) [Code_Near_Call]
;   <- 0xFFF1C747 (sub_FFF1C739) [Code_Near_Call]
;   <- 0xFFF1C755 (sub_FFF1C74E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1811E (sub_FFF1811E) [Code_Near_Call]
; ============================================================================

sub_FFF182B7:
  ; XREF IN: 0xFFF1762E(Code_Near_Jump), 0xFFF1C72F(Code_Near_Call), 0xFFF1C747(Code_Near_Call), 0xFFF1C755(Code_Near_Call)
  FFF182B7  7EA6              push.l  r6
  FFF182B9  FB62D82C0000      mov.l   #byte_2CD8, r6  ; XREF OUT: 0x00002CD8:byte_2CD8
  FFF182BF  0C                bra.s   loc_FFF182C3  ; XREF OUT: 0xFFF182C3:loc_FFF182C3
loc_FFF182C0:
  ; XREF IN: 0xFFF182C7(Code_Near_Jump)
  FFF182C0  395EFE            bsr.w   sub_FFF1811E  ; XREF OUT: 0xFFF1811E:sub_FFF1811E
loc_FFF182C3:
  ; XREF IN: 0xFFF182BF(Code_Near_Jump)
  FFF182C3  B0E5              movu.b  2[r6], r5
  FFF182C5  6105              cmp     #0, r5
  FFF182C7  21F9              bne.b   loc_FFF182C0  ; XREF OUT: 0xFFF182C0:loc_FFF182C0
  FFF182C9  F86401            mov.b   #1, [r6]
loc_FFF182CC:
  ; XREF IN: 0xFFF182D3(Code_Near_Jump)
  FFF182CC  3952FE            bsr.w   sub_FFF1811E  ; XREF OUT: 0xFFF1811E:sub_FFF1811E
  FFF182CF  B0E5              movu.b  2[r6], r5
  FFF182D1  6105              cmp     #0, r5
  FFF182D3  21F9              bne.b   loc_FFF182CC  ; XREF OUT: 0xFFF182CC:loc_FFF182CC
  FFF182D5  F86400            mov.b   #0, [r6]
  FFF182D8  3F6601            rtsd    #4, r6-r6

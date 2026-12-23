; ============================================================================
; Function: sub_FFF2A950
; Address:  0xFFF2A950 - 0xFFF2A98E (size=62 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF08001 (sub_FFF07FAC) [Code_Near_Call]
;   <- 0xFFF221A8 (sub_FFF221A1) [Code_Near_Call]
;   <- 0xFFF22218 (sub_FFF221E4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2AB6F (sub_FFF2AB6F) [Code_Near_Call]
;   -> 0xFFF2A90F (sub_FFF2A90F) [Code_Near_Call]
; ============================================================================

sub_FFF2A950:
  ; XREF IN: 0xFFF08001(Code_Near_Call), 0xFFF221A8(Code_Near_Call), 0xFFF22218(Code_Near_Call)
  FFF2A950  6E67              pushm   r6-r7
  FFF2A952  5B16              movu.b  r1, r6
  FFF2A954  EF61              mov.l   r6, r1
  FFF2A956  EF27              mov.l   r2, r7
  FFF2A958  391702            bsr.w   sub_FFF2AB6F  ; XREF OUT: 0xFFF2AB6F:sub_FFF2AB6F
  FFF2A95B  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2A961  F5574A            btst    #7, 4Ah[r5].b
  FFF2A964  2125              bne.b   loc_FFF2A989  ; XREF OUT: 0xFFF2A989:loc_FFF2A989
  FFF2A966  6106              cmp     #0, r6
  FFF2A968  1E                bne.s   loc_FFF2A96E  ; XREF OUT: 0xFFF2A96E:loc_FFF2A96E
  FFF2A969  F5564A            btst    #6, 4Ah[r5].b
  FFF2A96C  201D              beq.b   loc_FFF2A989  ; XREF OUT: 0xFFF2A989:loc_FFF2A989
loc_FFF2A96E:
  ; XREF IN: 0xFFF2A968(Code_Near_Jump)
  FFF2A96E  755164            cmp     #64h, r1 ; 'd'
  FFF2A971  2818              bge.b   loc_FFF2A989  ; XREF OUT: 0xFFF2A989:loc_FFF2A989
  FFF2A973  5B77              movu.b  r7, r7
  FFF2A975  6107              cmp     #0, r7
  FFF2A977  210D              bne.b   loc_FFF2A984  ; XREF OUT: 0xFFF2A984:loc_FFF2A984
  FFF2A979  3996FF            bsr.w   sub_FFF2A90F  ; XREF OUT: 0xFFF2A90F:sub_FFF2A90F
  FFF2A97C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2A982  F054              bset    #4, [r5].b
loc_FFF2A984:
  ; XREF IN: 0xFFF2A977(Code_Near_Jump)
  FFF2A984  6601              mov.l   #0, r1
  FFF2A986  3F6702            rtsd    #8, r6-r7
loc_FFF2A989:
  ; XREF IN: 0xFFF2A964(Code_Near_Jump), 0xFFF2A96C(Code_Near_Jump), 0xFFF2A971(Code_Near_Jump)
  FFF2A989  6611              mov.l   #1, r1
  FFF2A98B  3F6702            rtsd    #8, r6-r7

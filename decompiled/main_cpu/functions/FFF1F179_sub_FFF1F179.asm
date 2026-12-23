; ============================================================================
; Function: sub_FFF1F179
; Address:  0xFFF1F179 - 0xFFF1F192 (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF24565 (sub_FFF24565) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F179:
  ; XREF IN: 0xFFF1F130(Data_Offset)
  FFF1F179  7EA6              push.l  r6
  FFF1F17B  39EA53            bsr.w   sub_FFF24565  ; XREF OUT: 0xFFF24565:sub_FFF24565
  FFF1F17E  6646              mov.l   #4, r6
  FFF1F180  6101              cmp     #0, r1
  FFF1F182  14                beq.s   loc_FFF1F186  ; XREF OUT: 0xFFF1F186:loc_FFF1F186
  FFF1F183  6626              mov.l   #2, r6
  FFF1F185  08                bra.s   loc_FFF1F18D  ; XREF OUT: 0xFFF1F18D:loc_FFF1F18D
loc_FFF1F186:
  ; XREF IN: 0xFFF1F182(Code_Near_Jump)
  FFF1F186  75411A            mov.l   #1Ah, r1
  FFF1F189  0564CF01          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF1F18D:
  ; XREF IN: 0xFFF1F185(Code_Near_Jump)
  FFF1F18D  EF61              mov.l   r6, r1
  FFF1F18F  3F6601            rtsd    #4, r6-r6

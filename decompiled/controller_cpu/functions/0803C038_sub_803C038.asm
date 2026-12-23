; ============================================================================
; Function: sub_803C038
; Address:  0x0803C038 - 0x0803C078 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x0805C518 (sub_805C4E0) [Code_Near_Call]
; Callees (6):
;   -> 0x0803DAAE (sub_803DAAE) [Code_Near_Jump]
;   -> 0x0803DCB4 (sub_803DCB4) [Code_Near_Jump]
;   -> 0x0803DB9E (sub_803DB9E) [Code_Near_Jump]
;   -> 0x0803DDD0 (sub_803DDD0) [Code_Near_Jump]
;   -> 0x0803DEE4 (sub_803DEE4) [Code_Near_Jump]
;   -> 0x0803DFB6 (sub_803DFB6) [Code_Near_Jump]
; ============================================================================

sub_803C038:
  ; XREF IN: 0x0805C518(Code_Near_Call)
  0803C038  DFF81008          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0803C84C:off_803C84C, 0x20001044:unk_20001044
  0803C03C  90F84F02          LDRB.W  R0, [R0,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0803C040  8928              CMP     R0, #0x89
  0803C042  28BF              IT CS
  0803C044  8820              MOVCS   R0, #0x88
  0803C046  DFF84C1E          LDR.W   R1, =0x8062CA4  ; XREF OUT: 0x0803CE94:dword_803CE94
  0803C04A  01EB0010          ADD.W   R0, R1, R0,LSL#4
  0803C04E  4078              LDRB    R0, [R0,#1]
  0803C050  0528              CMP     R0, #5; switch 6 cases
  0803C052  10D8              BHI     def_803C054; jumptable 0803C054 default case  ; XREF OUT: 0x0803C076:def_803C054
  0803C054  DFE800F0          TBB.W   [PC,R0]; switch jump  ; XREF OUT: 0x0803C05E:loc_803C05E, 0x0803C062:loc_803C062, 0x0803C066:loc_803C066, 0x0803C06A:loc_803C06A
jpt_803C054:
  0803C058  03                DCB 3; jump table for switch statement
  0803C059  05                DCB 5
  0803C05A  0D                DCB 0xD
  0803C05B  07                DCB 7
  0803C05C  09                DCB 9
  0803C05D  0B                DCB 0xB
loc_803C05E:
  ; XREF IN: 0x0803C054(Code_Near_Jump)
  0803C05E  01F026BD          B.W     sub_803DAAE; jumptable 0803C054 case 0  ; XREF OUT: 0x0803DAAE:sub_803DAAE
loc_803C062:
  ; XREF IN: 0x0803C054(Code_Near_Jump)
  0803C062  01F027BE          B.W     sub_803DCB4; jumptable 0803C054 case 1  ; XREF OUT: 0x0803DCB4:sub_803DCB4
loc_803C066:
  ; XREF IN: 0x0803C054(Code_Near_Jump)
  0803C066  01F09ABD          B.W     sub_803DB9E; jumptable 0803C054 case 3  ; XREF OUT: 0x0803DB9E:sub_803DB9E
loc_803C06A:
  ; XREF IN: 0x0803C054(Code_Near_Jump)
  0803C06A  01F0B1BE          B.W     sub_803DDD0; jumptable 0803C054 case 4  ; XREF OUT: 0x0803DDD0:sub_803DDD0
loc_803C06E:
  ; XREF IN: 0x0803C054(Code_Near_Jump)
  0803C06E  01F039BF          B.W     sub_803DEE4; jumptable 0803C054 case 5  ; XREF OUT: 0x0803DEE4:sub_803DEE4
loc_803C072:
  ; XREF IN: 0x0803C054(Code_Near_Jump)
  0803C072  01F0A0BF          B.W     sub_803DFB6; jumptable 0803C054 case 2  ; XREF OUT: 0x0803DFB6:sub_803DFB6
def_803C054:
  ; XREF IN: 0x0803C052(Code_Near_Jump)
  0803C076  7047              BX      LR; jumptable 0803C054 default case
